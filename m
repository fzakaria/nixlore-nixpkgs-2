From: "SCOTT-HAMILTON" <SCOTT-HAMILTON@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Xtreme download manager (xdm)
Date: Fri, 28 Aug 2020 19:20:30 +0000
Message-ID: <96557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96557
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
****
A java app for people with a low bandwidth and an instable/unreliable internet connection (like me). I'm not sure how it works but it makes it possible to download extra large (or not) files with almost 100% success (instead of the famous **HTTP error 200 (curl error: Transferred a partial file); retrying in 294 m**). It also has a browser extension (directly synchronized with the desktop app).
**Metadata**

* homepage URL: https://subhra74.github.io/
* source URL: https://github.com/subhra74/xdm
* license: gpl2 (not sure if it's plus or only, I'd put gpl2Plus by default).
* platforms: all, it's java.

****
I mostly package stuff myself but here I really don't know anything about java. The project seems to be packaged with maven (pom.xml are maven only?) so I guess you could use https://github.com/NixOS/mvn2nix-maven-plugin.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/96557
