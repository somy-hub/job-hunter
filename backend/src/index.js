import dotenv from "dotenv"
import { connectDB } from "./db/db.js";
import { app } from "./app.js";
dotenv.config({ path: './.env' })
const PORT = process.env.PORT || 3000
const HOST = process.env.HOST || (process.env.NODE_ENV === "production" ? undefined : "127.0.0.1");
connectDB()
    .then(() => {
        app.listen(PORT, HOST, () => {
            console.log(`Server running at port : ${PORT}`);
        })
    }
    ).catch((error) => {
        console.log(`DB Connection failed: ${error}`);
    })
