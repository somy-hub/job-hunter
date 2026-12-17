import mongoose from "mongoose";
import { DB_NAME } from "../src/constants.js";
import { Job } from "../src/models/job.model.js";
import { User } from "../src/models/user.model.js";

const password = "JobHunterDemo123!";
const accounts = [
  {
    username: "demo-candidate",
    role: "jobSeeker",
    userProfile: {
      name: "Avery Rao",
      location: "india",
      primaryRole: "software_engineer",
      yearsOfExperience: "2",
      bio: "Frontend developer focused on accessible web applications.",
      skills: ["React", "JavaScript", "Accessibility"],
      doneOnboarding: true,
      publicProfile: true,
    },
  },
  {
    username: "demo-recruiter",
    role: "employer",
    userProfile: {
      companyName: "Northstar Studio",
      companyDescription: "A fictional product team building tools for small businesses.",
      address: { city: "Bengaluru", state: "Karnataka", country: "India" },
      industry: "Software",
      companySize: { from: 11, to: 50 },
      doneOnboarding: true,
    },
  },
];

const listings = [
  ["66a000000000000000000001", "Frontend Engineer", "Full-time", "Hybrid", "Bengaluru, India", 2, 900000, 1400000, ["React", "JavaScript", "CSS"], "Build accessible interfaces for our customer dashboard."],
  ["66a000000000000000000002", "Product Design Intern", "Internship", "Remote", "Remote", 0, 180000, 300000, ["Figma", "Prototyping"], "Help prototype and test improvements to the onboarding experience."],
  ["66a000000000000000000003", "Backend Engineer", "Full-time", "Onsite", "Pune, India", 3, 1200000, 1800000, ["Node.js", "Express", "MongoDB"], "Build and maintain APIs for our team collaboration tools."],
  ["66a000000000000000000004", "QA Automation Specialist", "Part-time", "Remote", "Remote", 1, 400000, 700000, ["Playwright", "JavaScript"], "Maintain browser tests and investigate release regressions."],
];

async function seed() {
  const uri = process.env.MONGODB_URL || "";
  if (!/^mongodb:\/\/(?:localhost|127\.0\.0\.1)(?::\d+)?\/?$/.test(uri)) {
    throw new Error("Demo seeding requires a local MongoDB URL such as mongodb://127.0.0.1:27017.");
  }
  await mongoose.connect(`${uri.replace(/\/$/, "")}/${DB_NAME}`, {
    serverSelectionTimeoutMS: 5000,
  });
  await User.init();
  const users = [];
  for (const account of accounts) {
    const email = `${account.username}@jobhunter.example`;
    let user = await User.findOne({ email });
    if (!user) {
      user = await User.create({ ...account, email, password });
    }
    if (user.role !== account.role || user.username !== account.username) {
      throw new Error(`Demo account conflicts with an existing user: ${email}`);
    }
    users.push(user);
  }
  const [, employer] = users;
  const now = new Date();
  const deadline = new Date(now.getTime() + 30 * 24 * 60 * 60 * 1000);
  for (const [id, title, type, workMode, location, experience, from, to, skills, summary] of listings) {
    const job = new Job({
      _id: id,
      employer: employer._id,
      title,
      description: `<h2>${title}</h2><p>${summary}</p>`,
      type,
      workMode,
      location,
      experience,
      salaryRange: { from, to },
      skills,
      responsibilities: [summary],
      benefits: ["Learning budget", "Flexible hours"],
      numberOfOpenings: 1,
      applicationDeadline: deadline,
      createdAt: now,
      updatedAt: now,
    });
    await job.validate();
    await Job.updateOne(
      { _id: job._id, employer: employer._id },
      { $setOnInsert: job.toObject() },
      { upsert: true, timestamps: false },
    );
    await User.updateOne(
      { _id: employer._id },
      { $addToSet: { "userProfile.jobListings": job._id } },
    );
  }
  console.log(`Demo jobs ready. Accounts: ${users.map(({ email }) => email).join(", ")}`);
}

try {
  await seed();
} catch (error) {
  console.error(error.message);
  process.exitCode = 1;
} finally {
  await mongoose.disconnect();
}
