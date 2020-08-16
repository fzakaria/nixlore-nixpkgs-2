From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] buildRustPackage: add darwin Security to buildInputs
Date: Sun, 16 Aug 2020 04:44:28 +0000
Message-ID: <95556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95556
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same as https://github.com/NixOS/nixpkgs/pull/83472 for rust.

cc @Mic92 I'm not sure if this is the most correct way of doing this?

Starting with `Security` as it is the most commonly needed with `buildRustPackage`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/95556
base-commit: 3bb54189b0c8132752fff320a3bf441118119a5e
