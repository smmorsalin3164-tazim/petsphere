import { cp, mkdir, rm } from "node:fs/promises";
const publicFiles=["index.html","styles.css","app.js","404.html","privacy.html","terms.html","robots.txt","sitemap.xml","assets"];
await rm("dist",{recursive:true,force:true});
await mkdir("dist",{recursive:true});
for(const file of publicFiles) await cp(file,`dist/${file}`,{recursive:true});
console.log("PetSphere static site built into dist/");