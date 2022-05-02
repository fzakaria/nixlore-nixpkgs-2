From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bionic: fix evaluation on some platforms
Date: Mon, 02 May 2022 14:59:26 +0000
Message-ID: <171268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171268
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Channel update scripts were blocked on this.
Conversion from hard errors to soft throws is significant.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/171268
base-commit: e96fa424d0fbef1cbaa6b344c83c76ab5734b51e
