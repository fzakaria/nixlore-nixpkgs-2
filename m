From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libredirect is failed to build on MacOS (unstable channel)
Date: Sun, 17 Oct 2021 22:08:04 +0000
Message-ID: <141811.c945203034@nixpkgs.nixlore.dev>
In-Reply-To: <141811@nixpkgs.nixlore.dev>
References: <141811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141811#issuecomment-945203034
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cannot reproduce, it builds for me. Your channels say you are on commit ee084c02040e864eeeb4cf4f8538d92f7c675671 but the hash of the derivation `/nix/store/cjpqz1r3z04lh16f6mfms47p7w93f2in-libredirect-0.drv` is not correct for that commit. Can you figure out what commit you are building libredirect from?
