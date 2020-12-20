From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking issue: remove deluge-1_x and libtorrent-rasterbar-1_1_x
Date: Sun, 20 Dec 2020 19:54:44 +0000
Message-ID: <107280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107280
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should phase out deluge-1_x in favor of deluge-2_x over the course of two releases. 

- In 21.03, add an evaluation warning to encourage users to upgrade to deluge 2.x
- In 21.09, remove the deluge-1_x and libtorrent-rasterbar-1_1_x packages

Any comments or suggestions are welcome.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/107280
