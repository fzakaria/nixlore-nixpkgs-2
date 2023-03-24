From: "Peter015" <Peter015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] regreet: run through dbus
Date: Fri, 24 Mar 2023 01:41:10 +0000
Message-ID: <222826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222826
X-GitHub-Login: Peter015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Change the regreet default command to run through dbus-run-session for faster startup time.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/222826
base-commit: 6ed41bd5adfe0a378e784fa7553874994dc40858
