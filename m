From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: git-annex broken in master
Date: Sun, 05 Dec 2021 21:38:03 +0000
Message-ID: <148780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148780
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to https://hydra.nixos.org/job/nixpkgs/trunk/git-annex.x86_64-linux, the build was broken 2 days ago when the test suite started failing. git-annex itself doesn't appear to have changed, so it's probably a side-effect of some other update.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/148780
