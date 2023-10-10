From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/release: don't block on firefox tests
Date: Tue, 10 Oct 2023 10:21:52 +0000
Message-ID: <260185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260185
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't recall when these tests last discovered a real problem. Having to do many manual restarts is annoying, e.g.
  https://hydra.nixos.org/build/237622614#tabs-buildsteps

_Usual checklist does not apply here._

---
GitHub: https://github.com/NixOS/nixpkgs/pull/260185
base-commit: af99452de57525c133ce15d211d4e6982fbebe9f
