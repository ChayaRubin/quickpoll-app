const { PrismaClient } = require('@prisma/client');
const prisma = new PrismaClient();

async function getPolls() {
  return prisma.poll.findMany({
    orderBy: { createdAt: 'desc' },
    include: { options: true },
  });
}

async function getPollById(id) {
  const poll = await prisma.poll.findUnique({
    where: { id: Number(id) },
    include: { options: true },
  });
  if (!poll) return null;
  return poll;
}

async function createPoll(question, options, createdBy = null) {
  return prisma.poll.create({
    data: {
      question: question.trim(),
      createdBy: createdBy?.trim() || null,
      options: {
        create: options.map((opt) => ({ text: opt.text?.trim() || opt })),
      },
    },
    include: { options: true },
  });
}

async function deletePoll(id) {
  await prisma.poll.delete({
    where: { id: Number(id) },
  });
  return true;
}

async function vote(pollId, optionId, userId) {
  const poll = await prisma.poll.findUnique({
    where: { id: Number(pollId) },
    include: { options: true },
  });
  if (!poll) return null;

  const option = poll.options.find((o) => o.id === Number(optionId));
  if (!option) return null;

  const existing = await prisma.vote.findFirst({
    where: {
      pollId: poll.id,
      userId: Number(userId),
    },
  });
  if (existing) {
    const err = new Error('You have already voted on this poll');
    err.status = 400;
    throw err;
  }

  await prisma.$transaction([
    prisma.vote.create({
      data: {
        poll: { connect: { id: poll.id } },
        option: { connect: { id: option.id } },
        user: { connect: { id: Number(userId) } },
      },
    }),
    prisma.option.update({
      where: { id: option.id },
      data: { votesCount: { increment: 1 } },
    }),
  ]);

  return getPollById(pollId);
}

module.exports = {
  getPolls,
  getPollById,
  createPoll,
  deletePoll,
  vote,
};
