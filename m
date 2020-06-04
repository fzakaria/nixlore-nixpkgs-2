From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] buildGoModule: require vendorSha256 to be set in packages
Date: Thu, 04 Jun 2020 04:13:09 +0000
Message-ID: <89454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89454
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Require `vendorSha256` to be set in packages with either a checksum or null.

cc @Mic92

---
GitHub: https://github.com/NixOS/nixpkgs/pull/89454
base-commit: fcb717f0dfcbc0dd1b766566ff8faae9420c7736
