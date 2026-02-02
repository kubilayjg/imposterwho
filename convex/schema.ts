import { defineSchema, defineTable } from "convex/server";
import { v } from "convex/values";

export default defineSchema({
  rooms: defineTable({
    roomCode: v.string(),
    hostId: v.string(),
    status: v.string(),
    players: v.array(
      v.object({
        id: v.string(),
        name: v.string(),
        isReady: v.boolean(),
      })
    ),
    category: v.object({
      id: v.string(),
      nameKey: v.string(),
      emoji: v.string(),
      words: v.array(
        v.object({
          word: v.string(),
          hint: v.string(),
        })
      ),
    }),
    imposterCount: v.number(),
    secretWord: v.optional(v.string()),
    imposterIds: v.array(v.string()),
    showingResults: v.optional(v.boolean()),
  }).index("by_room_code", ["roomCode"]),
});
