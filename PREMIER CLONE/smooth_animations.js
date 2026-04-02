const fs = require('fs');
const glob = require('glob'); // wait, glob might not be installed, use fs.readdirSync

const files = fs.readdirSync('.').filter(f => f.endsWith('.html'));

files.forEach(filepath => {
    let content = fs.readFileSync(filepath, 'utf8');

    content = content.replace(/1\.2s cubic-bezier\(0\.77, 0, 0\.175, 1\)/g, "1.6s cubic-bezier(0.83, 0, 0.17, 1)");
    content = content.replace(/setTimeout\(\(\) => shield\.remove\(\), 1200\)/g, "setTimeout(() => shield.remove(), 1600)");
    content = content.replace(/setTimeout\(\(\) => \{ window\.location\.href = target\.href; \}, 900\)/g, "setTimeout(() => { window.location.href = target.href; }, 1500)");
    content = content.replace(/scale\(\$\{overlayState === 'idle' \? 1 : 0\.98\}\)/g, "scale(${overlayState === 'idle' ? 1 : 0.95})");

    fs.writeFileSync(filepath, content, 'utf8');
});

console.log("Updated HTML files via Node.");
