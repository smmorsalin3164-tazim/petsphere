import { access, readFile } from "node:fs/promises";
const required=["index.html","styles.css","app.js","assets/petsphere-mark.svg","database/schema.sql","README.md","wrangler.toml"];
for(const file of required){await access(file);console.log("✓",file);}
const html=await readFile("index.html","utf8");if(!html.includes('id="listing-grid"'))throw new Error("Listing grid missing");
const js=await readFile("app.js","utf8");if(!js.includes("function render"))throw new Error("Listing renderer missing");
console.log("PetSphere project checks passed.");