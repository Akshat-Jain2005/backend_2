const functions = require("firebase-functions");
const admin = require("firebase-admin");
const { Deepgram } = require("@deepgram/sdk");
const cors = require("cors")({ origin: true });
admin.initializeApp();

exports.getEphemeralTokens = functions.https.onRequest((req, res) => {
  cors(req, res, async () => {
    try {
      const deepgramKey = functions.config().keys.deepgram || process.env.DEEPGRAM_API_KEY;
      const deepgram = new Deepgram(deepgramKey);
      
      const keyResult = await deepgram.keys.create(
        process.env.DEEPGRAM_PROJECT_ID || "PROJECT_ID",
        "Temp User",
        ["usage:write"],
        { timeToLive: 10 } 
      );

      res.json({
        deepgramKey: keyResult.key,
        groqKey: functions.config().keys.groq,
        murfKey: functions.config().keys.murf,
        voiceModel: "en-US-falcon"
      });
    } catch (error) {
      res.status(500).json({ error: "Backend Handshake Failed" });
    }
  });
});