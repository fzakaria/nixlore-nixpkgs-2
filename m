From: "bestlem" <bestlem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacsMacport: build fails on aarch64-darwin
Date: Tue, 17 Jan 2023 12:22:04 +0000
Message-ID: <127902.c1385344947@nixpkgs.nixlore.dev>
In-Reply-To: <127902@nixpkgs.nixlore.dev>
References: <127902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127902#issuecomment-1385344947
X-GitHub-Login: bestlem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Atemu that was done some time ago. Is it true now with llvm 14 or 15?

I come from the Mac±/ports world where you have to have a different Xcode for each version of macOS. That is probably because of the Apple SDK but the version of clang also changes.

I also have had nix emacs crash on me but not used much as I am still learning.
