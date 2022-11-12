From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: joplin-desktop: clicking on links does not open a browser
Date: Sat, 12 Nov 2022 10:44:44 +0000
Message-ID: <200833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200833
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When I click on a link in joplin-desktop, it doesn't open my browser.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install and open `joplin-desktop`.
2. In the sample documents, e.g. "Welcome to Joplin", try clicking on some links.
3. Nothing happens.

### Expected behavior
Clicking on links should open a web browser.

### Additional context
This is perhaps a generic issue related to how AppImage applications get packaged in nixpkgs?

### Notify maintainers
@HugoReeves 

### Metadata
NixOS 22.05 / GNOME.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/200833
