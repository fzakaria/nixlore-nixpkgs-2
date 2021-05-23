From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/filesystems: condition mount-pstore.service on unmounted /sys/fs/pstore (once more)
Date: Sun, 23 May 2021 12:27:39 +0000
Message-ID: <124148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124148
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

backport of #123902.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/124148
base-commit: 7375cb1c0edfdbfb9ea76f02136f24001527fdfa
