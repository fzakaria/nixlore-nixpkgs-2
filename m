From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] magma: use cmake rules
Date: Thu, 10 Sep 2020 20:08:20 +0000
Message-ID: <97703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97703
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the default CMake install phase now works. All of the
install things are there, so let's just use that.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/97703
base-commit: 173be457470b9fe552edfc2564ae9f0f74107e57
