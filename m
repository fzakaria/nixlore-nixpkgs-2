From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: anki: update to latest version
Date: Sun, 07 Jun 2020 15:39:16 +0000
Message-ID: <89745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89745
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the nix expression itself has a lot of dead/strange code and can be cleaned up as well.  I started with the simple format here, but I can't actually get the `master` branch `anki` to build cleanly for me -- even though it built for Hydra and I'm using sandboxing.

https://github.com/NixOS/nixpkgs/pull/89715

---
GitHub: https://github.com/NixOS/nixpkgs/issues/89745
