
require("dotenv").config();
const { genkit } = require("genkit");
const { googleAI } = require("@genkit-ai/googleai");
const { onCall } = require("firebase-functions/v2/https");
const admin = require("firebase-admin");

admin.initializeApp();

const ai = genkit({
  plugins: [googleAI()],
});

exports.generateStory = onCall(async (request) => {
  try {
    const prompt = request.data.prompt;

    if (!prompt || prompt.length > 200) {
      throw new Error("Invalid prompt");
    }

    const response = await ai.generate({
      model: "googleai/gemini-2.5-flash",  // ✅ string — always works
      prompt: `Write a short creative story: ${prompt}`,
    });

    const story = response?.text ?? "No story generated";


    // 💾 save in Firestore
    const db = admin.firestore();

    await db.collection("stories").add({
      prompt: prompt,
      story: story,
      createdAt: new Date(),
    });
    return { story };

  } catch (error) {
    console.error("🔥 FULL ERROR:", error);
    throw new Error(error.message);
  }
});
