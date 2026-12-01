const { onDocumentCreated } = require("firebase-functions/v2/firestore");
const { onSchedule } = require("firebase-functions/v2/scheduler");
const admin = require("firebase-admin");

admin.initializeApp();
const db = admin.firestore();

// Send Push Notification on New Chat Message
exports.onNewMessage = onDocumentCreated("chats/{chatId}/messages/{messageId}", async (event) => {
  const msg = event.data.data();
  const chatId = event.params.chatId;
  if (!msg) return;

  const chatDoc = await db.collection("chats").doc(chatId).get();
  if (!chatDoc.exists) return;
  const chat = chatDoc.data();

  const senderDoc = await db.collection("users").doc(msg.senderId).get();
  const senderName = senderDoc.exists ? senderDoc.data().username : "CHATRA User";

  const targets = (chat.participantIds || []).filter((uid) => uid !== msg.senderId);
  for (const uid of targets) {
    if ((chat.mutedBy || []).includes(uid)) continue;
    const userDoc = await db.collection("users").doc(uid).get();
    const tokens = userDoc.exists ? userDoc.data().fcmTokens || [] : [];
    if (tokens.length === 0) continue;

    await admin.messaging().sendEachForMulticast({
      tokens,
      notification: {
        title: chat.type === "group" ? `${chat.groupName || "Group"} • ${senderName}` : senderName,
        body: msg.type === "text" ? msg.content : `Sent a ${msg.type}`,
      },
      data: { chatId, type: "chat_message" },
    });
  }
});

// Send High-Priority Push Notification on Incoming Call
exports.onIncomingCall = onDocumentCreated("calls/{callId}", async (event) => {
  const call = event.data.data();
  if (!call || call.status !== "ringing") return;

  const callerDoc = await db.collection("users").doc(call.callerId).get();
  const callerName = callerDoc.exists ? callerDoc.data().username : "CHATRA Call";

  for (const uid of call.receiverIds || []) {
    const userDoc = await db.collection("users").doc(uid).get();
    const tokens = userDoc.exists ? userDoc.data().fcmTokens || [] : [];
    if (tokens.length === 0) continue;

    await admin.messaging().sendEachForMulticast({
      tokens,
      notification: {
        title: `Incoming ${call.type === "video" ? "Video" : "Voice"} Call`,
        body: `${callerName} is calling you on CHATRA`,
      },
      data: { callId: event.params.callId, type: "incoming_call" },
      android: { priority: "high" },
    });
  }
});

// Cleanup Expired 24-Hour Statuses Every Hour
exports.cleanupExpiredStatuses = onSchedule("every 1 hours", async () => {
  const now = admin.firestore.Timestamp.now();
  const snap = await db.collection("statuses").where("expiresAt", "<=", now).get();
  const batch = db.batch();
  snap.docs.forEach((doc) => batch.delete(doc.ref));
  await batch.commit();
});
