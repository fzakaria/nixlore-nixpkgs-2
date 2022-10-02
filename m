From: "the-argus" <the-argus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add mkDefault to environment.etc.issue
Date: Sun, 02 Oct 2022 16:39:13 +0000
Message-ID: <194098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/194098
X-GitHub-Login: the-argus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I would like to be able to customize ``/etc/issue``. Adding mkDefault to its definition [https://github.com/NixOS/nixpkgs/blob/50f9b3107a09ed35bbf3f9ab36ad2683619debd2/nixos/modules/services/ttys/getty.nix#L149](https://github.com/NixOS/nixpkgs/blob/50f9b3107a09ed35bbf3f9ab36ad2683619debd2/nixos/modules/services/ttys/getty.nix#L149)
would allow for that.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/194098
