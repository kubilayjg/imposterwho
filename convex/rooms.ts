import { v } from "convex/values";
import { mutation, query } from "./_generated/server";

export const createRoom = mutation({
  args: {
    roomCode: v.string(),
    hostId: v.string(),
    hostName: v.string(),
    category: v.string(),
    imposterCount: v.string(),
  },
  handler: async (ctx, args) => {
    const category = JSON.parse(args.category);
    const imposterCount = Number(args.imposterCount);
    const roomId = await ctx.db.insert("rooms", {
      roomCode: args.roomCode,
      hostId: args.hostId,
      status: "waiting",
      players: [{ id: args.hostId, name: args.hostName, isReady: true }],
      category,
      imposterCount,
      secretWord: undefined,
      imposterIds: [],
    });
    return roomId;
  },
});

export const getRoom = query({
  args: { roomCode: v.string() },
  handler: async (ctx, args) => {
    const room = await ctx.db
      .query("rooms")
      .withIndex("by_room_code", (q) => q.eq("roomCode", args.roomCode.toUpperCase()))
      .first();
    return room;
  },
});

export const joinRoom = mutation({
  args: {
    roomCode: v.string(),
    playerId: v.string(),
    playerName: v.string(),
  },
  handler: async (ctx, args) => {
    const room = await ctx.db
      .query("rooms")
      .withIndex("by_room_code", (q) => q.eq("roomCode", args.roomCode.toUpperCase()))
      .first();

    if (!room) return { success: false, error: "room_not_found" };
    if (room.status !== "waiting") return { success: false, error: "game_started" };

    const hasPlayer = room.players.some(
      (player: { id: string }) => player.id === args.playerId
    );
    if (hasPlayer) return { success: true };

    await ctx.db.patch(room._id, {
      players: [...room.players, { id: args.playerId, name: args.playerName, isReady: false }],
    });

    return { success: true };
  },
});

export const leaveRoom = mutation({
  args: {
    roomCode: v.string(),
    playerId: v.string(),
  },
  handler: async (ctx, args) => {
    const room = await ctx.db
      .query("rooms")
      .withIndex("by_room_code", (q) => q.eq("roomCode", args.roomCode.toUpperCase()))
      .first();

    if (!room) return { success: false };

    if (room.hostId === args.playerId) {
      await ctx.db.delete(room._id);
      return { success: true };
    }

    await ctx.db.patch(room._id, {
      players: room.players.filter((p) => p.id !== args.playerId),
    });
    return { success: true };
  },
});

export const updatePlayerName = mutation({
  args: {
    roomCode: v.string(),
    playerId: v.string(),
    newName: v.string(),
  },
  handler: async (ctx, args) => {
    const room = await ctx.db
      .query("rooms")
      .withIndex("by_room_code", (q) => q.eq("roomCode", args.roomCode.toUpperCase()))
      .first();

    if (!room) return { success: false };

    await ctx.db.patch(room._id, {
      players: room.players.map((p) =>
        p.id === args.playerId ? { ...p, name: args.newName } : p
      ),
    });
    return { success: true };
  },
});

export const startGame = mutation({
  args: { roomCode: v.string() },
  handler: async (ctx, args) => {
    const room = await ctx.db
      .query("rooms")
      .withIndex("by_room_code", (q) => q.eq("roomCode", args.roomCode.toUpperCase()))
      .first();

    if (!room) return { success: false };
    if (room.players.length < 3) return { success: false };

    const words = room.category.words;
    const selectedWord = words[Math.floor(Math.random() * words.length)].word;

    const playerIds = room.players.map((p) => p.id);
    const shuffledIds = [...playerIds].sort(() => Math.random() - 0.5);
    const liarIds = shuffledIds.slice(0, room.imposterCount);

    await ctx.db.patch(room._id, {
      status: "playing",
      secretWord: selectedWord,
      imposterIds: liarIds,
    });
    return { success: true };
  },
});

export const showResults = mutation({
  args: { roomCode: v.string() },
  handler: async (ctx, args) => {
    const room = await ctx.db
      .query("rooms")
      .withIndex("by_room_code", (q) => q.eq("roomCode", args.roomCode.toUpperCase()))
      .first();

    if (!room) return { success: false };

    await ctx.db.patch(room._id, {
      showingResults: true,
    });
    return { success: true };
  },
});

export const nextRound = mutation({
  args: { roomCode: v.string() },
  handler: async (ctx, args) => {
    const room = await ctx.db
      .query("rooms")
      .withIndex("by_room_code", (q) => q.eq("roomCode", args.roomCode.toUpperCase()))
      .first();

    if (!room) return { success: false };

    const words = room.category.words;
    const selectedWord = words[Math.floor(Math.random() * words.length)].word;

    const playerIds = room.players.map((p) => p.id);
    const shuffledIds = [...playerIds].sort(() => Math.random() - 0.5);
    const liarIds = shuffledIds.slice(0, room.imposterCount);

    await ctx.db.patch(room._id, {
      status: "playing",
      secretWord: selectedWord,
      imposterIds: liarIds,
      showingResults: false,
    });
    return { success: true };
  },
});

export const endGame = mutation({
  args: { roomCode: v.string() },
  handler: async (ctx, args) => {
    const room = await ctx.db
      .query("rooms")
      .withIndex("by_room_code", (q) => q.eq("roomCode", args.roomCode.toUpperCase()))
      .first();

    if (!room) return { success: false };

    await ctx.db.patch(room._id, {
      status: "finished",
    });
    return { success: true };
  },
});

export const deleteRoom = mutation({
  args: { roomCode: v.string() },
  handler: async (ctx, args) => {
    const room = await ctx.db
      .query("rooms")
      .withIndex("by_room_code", (q) => q.eq("roomCode", args.roomCode.toUpperCase()))
      .first();

    if (room) {
      await ctx.db.delete(room._id);
    }
    return { success: true };
  },
});
