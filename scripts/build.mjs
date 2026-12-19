import { cp, mkdir, rm } from "node:fs/promises";
const files=["index.html","styles.css","app.js","404.html","privacy.html","terms.html","robots.txt","assets","docs"];
await rm("dist",{recursive:true,force:true});await mkdir("dist",{recursive:true});
for(const file of files){try{await cp(file,`dist/${file}`,{recursive:true});}catch(error){if(error.code!=="ENOENT")throw error;}}
console.log("PetSphere static build completed.");