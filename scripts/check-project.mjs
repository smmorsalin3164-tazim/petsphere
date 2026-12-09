import { readFile, access } from "node:fs/promises";
const required=["index.html","styles.css","app.js","functions/api/[[path]].js","database/schema.sql","README.md","docs/PROJECT-PLAN.md","docs/DEPLOYMENT.md"];
for(const file of required){await access(file);console.log("OK",file)}
const html=await readFile("index.html","utf8");
for(const id of ["products","filters","lead","search","services","adoption"]) if(!html.includes(`id="${id}"`)) throw new Error("Missing required UI element: "+id);
const api=await readFile("functions/api/[[path]].js","utf8");
for(const route of ["health","categories","listings","leads"]) if(!api.includes(route)) throw new Error("Missing API route: "+route);
const schema=await readFile("database/schema.sql","utf8");
for(const table of ["users","sellers","listings","orders","order_items","service_bookings","partner_leads","reviews","favorites","admin_audit_log"]) if(!schema.includes("CREATE TABLE IF NOT EXISTS "+table)) throw new Error("Missing D1 table: "+table);
console.log("PetSphere project checks passed.");