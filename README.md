# 🚀 Jobhunter – AI-Powered MERN Job Portal

## Run locally

On Windows, use PowerShell with Node.js 22, npm, and MongoDB Community Server available on your PATH. From the project root, run:

```powershell
powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\start-local.ps1 -Demo
```

Open [JobHunter](http://localhost:5173/). The script installs missing dependencies from the lockfiles, creates local environment files with generated token secrets, and starts the database, API, and frontend. Use `-Install` to reinstall dependencies after a lockfile change. Omit `-Demo` to start without adding sample data.

| Demo role | Email | Password |
| --- | --- | --- |
| Job seeker | `demo-candidate@jobhunter.example` | `JobHunterDemo123!` |
| Recruiter | `demo-recruiter@jobhunter.example` | `JobHunterDemo123!` |

The recruiter owns four fictional listings. The job seeker can browse, save, and apply to them. Sign in as the recruiter to see the application on the dashboard and move it to the shortlist. Running the demo seed again preserves existing listings and account activity.

For manual startup, start MongoDB on `127.0.0.1:27017`. Run `npm ci` in both `backend` and `frontend`, configure their environment files from the samples, and run `npm run dev` in each directory. Use `npm run seed:demo` in the backend to add the sample data to the local database.

OpenAI job description generation and Cloudinary media uploads require service credentials in `backend/.env`. Without a TinyMCE key, the job description form uses a plain text field. Skills can be entered manually when suggestions are unavailable.

### Bridging Careers and Companies with Artificial Intelligence

[![Live Demo](https://img.shields.io/badge/Demo-Live-green?style=for-the-badge)](#live-demo)
[![Made with MERN](https://img.shields.io/badge/Stack-MERN-blue?style=for-the-badge)](#tech-stack)
[![AI Integration](https://img.shields.io/badge/AI-OpenAI%20API-orange?style=for-the-badge)](#features)

---

## 📘 Table of Contents

1. [About Jobhunter](#about-jobhunter)
2. [Live Demo](#live-demo)
3. [Features](#features)
4. [Tech Stack](#tech-stack)
5. [Screenshots](#screenshots)
6. [AI-Powered Modules](#ai-powered-modules)
7. [Contributors](#contributors)
8. [Note from the Author](#note-from-the-author)

---

## 🧭 About Jobhunter

Welcome to **Jobhunter**, a full-stack **MERN job portal project** that connects **job seekers** and **employers** through an intelligent, AI-enhanced recruitment experience.  

Whether you’re a **developer looking for a GitHub project with AI integration**, or an **organization exploring how AI can enhance hiring workflows**, Jobhunter is a modern example of integrating **AI + MERN stack** effectively.

### 🔍 Why Jobhunter?

Jobhunter isn’t just another job portal — it’s a **smart recruitment ecosystem** that leverages **OpenAI’s API** to automatically generate **personalized job descriptions**, helping companies attract better candidates faster.

---

### 🧩 Specializations

#### 👩‍💼 For Job Seekers
- Search and filter jobs based on skills, location, and experience.  
- Manage your **profile**, **skills**, and **work experience** intuitively.  
- Track all your applications and saved jobs from a single dashboard.

#### 🏢 For Employers
- Create and manage job postings with ease.  
- Use **AI to generate compelling job descriptions** automatically.  
- Track applicants, shortlist candidates, and manage your recruitment funnel.  

#### 🤖 AI-Powered Job Description Generator
Jobhunter uses **OpenAI’s GPT-based API** to generate **SEO-optimized, personalized job descriptions**.  
This makes hiring faster, improves job post visibility, and attracts high-quality applicants — a feature that sets Jobhunter apart from traditional job portals.

---

## 🌐 Live Demo

🔗 **[Visit Jobhunter Live](https://job-hunter.noobnarayan.in)**  
> Experience the AI-powered job portal built with the MERN stack.

---

## ⚙️ Features

✅ **User Authentication** — Secure signup & login using JWT.  
✅ **AI Job Description Generator** — Auto-generate optimized job posts using OpenAI.  
✅ **Job Search & Filtering** — Advanced filters for job type, category, and location.  
✅ **Profile Management** — Upload profile photos, add skills, education, and work history.  
✅ **Employer Dashboard** — Manage listings, applicants, and job analytics.  
✅ **Application Tracking System (ATS)** — View, update, and manage job applications.  
✅ **Company Management** — Maintain company profiles and recruit effortlessly.  
✅ **Cloud Image Uploads** — Seamless media uploads with Cloudinary.  
✅ **Responsive UI** — Fully optimized for mobile, tablet, and desktop.  

---

## 🧠 Tech Stack

**Frontend:** React.js, Tailwind CSS  
**Backend:** Node.js, Express.js  
**Database:** MongoDB  
**State Management:** Redux Toolkit  
**Authentication:** JWT (JSON Web Token)  
**Image Handling:** Cloudinary, Multer  
**AI Integration:** OpenAI API  
**Deployment:**  
- Frontend → Vercel / Cloudflare  
- Backend → AWS EC2 + Nginx + PM2  
**CI/CD:** GitHub Actions  

---

## 🖼️ Screenshots

### Homepage  
![Homepage](https://github.com/noobnarayan/job-hunter/blob/main/readme%20media/Homepage.gif)

### Login Page  
![Login Page](https://github.com/noobnarayan/job-hunter/blob/main/readme%20media/Login.png)

### Signup Page  
![Signup Page](https://github.com/noobnarayan/job-hunter/blob/main/readme%20media/signup.png)

### User Onboarding  
![User Onboarding](https://github.com/noobnarayan/job-hunter/blob/main/readme%20media/User%20Onboarding.png)

### Job Listings  
![Job Listings](https://github.com/noobnarayan/job-hunter/blob/main/readme%20media/job%20listings.png)

### Job Details  
![Job Details](https://github.com/noobnarayan/job-hunter/blob/main/readme%20media/job%20details.png)

### Saved Jobs  
![Saved Jobs](https://github.com/noobnarayan/job-hunter/blob/main/readme%20media/Saved%20jobs.png)

### Companies Page  
![Companies Page](https://github.com/noobnarayan/job-hunter/blob/main/readme%20media/Companies%20page.png)

### Update Resume  
<img width="960" alt="update resume" src="https://github.com/noobnarayan/job-hunter/assets/51719413/38b110bf-b929-4f21-9548-38489a54b436">

### About Section  
![About Section](https://github.com/noobnarayan/job-hunter/raw/main/readme%20media/about%20section.gif)

### Work Experience  
![Work Experience](https://github.com/noobnarayan/job-hunter/raw/main/readme%20media/Work%20Experience.png)

### Add Skills  
![Add Skills](https://github.com/noobnarayan/job-hunter/raw/main/readme%20media/Add%20skills.gif)

### Update Social Profiles  
![Update Social Profiles](https://github.com/noobnarayan/job-hunter/raw/main/readme%20media/Update%20social%20profiles.gif)

### Company Dashboard  
![Company Dashboard](https://github.com/noobnarayan/job-hunter/raw/main/readme%20media/Company%20Dashboard.png)

### Applicants Page  
![Applicants](https://github.com/noobnarayan/job-hunter/raw/main/readme%20media/Applicants.png)

### Post Job Page  
![Post Job](https://github.com/noobnarayan/job-hunter/raw/main/readme%20media/Post%20job.png)

### User Profile Page  
![User Profile](https://github.com/noobnarayan/job-hunter/raw/main/readme%20media/job-hunter.noobnarayan.in_user_65e0d7b99d544216cb453002.png)

---

## 🤖 AI-Powered Modules

### 🧩 Job Description Generator  
https://github.com/noobnarayan/job-hunter/assets/51719413/da0408db-0c20-47e7-a50d-e72f2becb678

### 🏫 University Search  
https://github.com/noobnarayan/job-hunter/assets/51719413/035f09ca-0372-425a-8cb3-974fad2457a6

### 💡 Skills Search  
https://github.com/noobnarayan/job-hunter/assets/51719413/b38ca120-0633-4095-8e8b-5e697f8b9de5

### 🏢 Company Search  
https://github.com/noobnarayan/job-hunter/assets/51719413/83608619-0fbe-49f7-b34d-57334c88266a

### ✍️ Update About Section  
https://github.com/noobnarayan/job-hunter/assets/51719413/6a222608-9573-44f6-b10b-227e4e3ad639

---

## 👨‍💻 Contributors

| Name | GitHub Profile |
|------|----------------|
| **Narayan Das** | [@noobnarayan](https://github.com/noobnarayan) |

---

## 💬 Note from the Author

I created **Jobhunter** years ago as a **fresher**, primarily as a **learning project** to explore the **MERN stack** and experiment with **AI integration** using OpenAI APIs.  

The project might have **several issues**, **non-optimal patterns**, or **areas lacking best practices** — as it was built during my early development journey.  

💡 **Feel free to explore, raise issues, and contribute improvements!**  
Your contributions, bug reports, and pull requests are always welcome 🙌

---

## 🏁 Final Words

Jobhunter is an **open-source MERN + AI job portal project** created to demonstrate how **AI-driven automation** can transform hiring.  
It’s perfect for:
- 💻 Developers exploring **MERN stack with AI integration**
- 🧠 Students building **portfolio projects with OpenAI**
- 🏢 Recruiters or startups building **AI job boards**
- ⚙️ Teams learning **full-stack deployment on AWS + Vercel**

> ⭐ **Star this repository** if you find it useful — it motivates continued improvements!

---

### 🔍 SEO Keywords (for GitHub Search)
> MERN Stack Project, AI Job Portal, OpenAI Integration, React Node MongoDB, Job Board App, Job Application Tracker, AI Recruitment Tool, Full Stack Project, Cloudinary, Redux Toolkit, Node.js Express.js Project, AI Job Description Generator, GitHub MERN Project, AI Powered Job Portal, Job Board with AI, Student Project MERN, Open Source Job Portal
