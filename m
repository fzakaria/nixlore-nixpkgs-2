From: "ursi" <ursi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildInputs and nativeBuildInputs swapped in documentation
Date: Tue, 15 Dec 2020 07:19:30 +0000
Message-ID: <106950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106950
X-GitHub-Login: ursi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blame/f3103172fdfa364f5b1e153956f77ad83d76342b/doc/stdenv/cross-compilation.chapter.md#L78
> And indeed `buildInputs` and `nativeBuildInputs` have covered these simpler build-time and run-time (respectively) changes for many years

They way it's worded says `buildInputs` are for build-time and `nativeBuildInputs` are for run-time. The other documentation leads me to believe it is the other way around.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/106950
