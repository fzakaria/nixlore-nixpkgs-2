From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Replace all uses of libappindicator with libayatana-appindicator
Date: Thu, 27 Aug 2020 00:55:17 +0000
Message-ID: <96420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96420
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
libappindicator is pretty much dead IIRC but debian is maintaining it as a fork libayatana-appindicator which is now in nixpkgs https://github.com/NixOS/nixpkgs/pull/88783.

I'm opening this issue to remind people to not add libappindicator support to packages because we don't want that package in nixpkgs anyways, and to please use libayatana-appindicator if the project has made changes to support it.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/96420
