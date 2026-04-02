import glob

for filepath in glob.glob("*.html"):
    with open(filepath, 'r', encoding='utf-8') as f:
        content = f.read()

    # Update transition timing and ease
    content = content.replace("1.2s cubic-bezier(0.77, 0, 0.175, 1)", "1.6s cubic-bezier(0.83, 0, 0.17, 1)")

    # Shield timeout
    content = content.replace("setTimeout(() => shield.remove(), 1200)", "setTimeout(() => shield.remove(), 1600)")

    # Wait time before page jump.
    content = content.replace("setTimeout(() => { window.location.href = target.href; }, 900)", "setTimeout(() => { window.location.href = target.href; }, 1500)")

    # Scale adjustment for more pronounced zoom effect
    content = content.replace("transform: `scale(${overlayState === 'idle' ? 1 : 0.98})`", "transform: `scale(${overlayState === 'idle' ? 1 : 0.95})`")

    with open(filepath, 'w', encoding='utf-8') as f:
        f.write(content)

print("Updated HTML files for smoother transitions.")
