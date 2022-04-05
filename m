From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] firefox{,-bin}: 98.0.2 -> 99.0; firefox-esr: 91.7.1esr -> 91.8.0esr; rust-cbindgen: 0.20 -> 0.21
Date: Tue, 05 Apr 2022 11:46:24 +0000
Message-ID: <167255.c1088604640@nixpkgs.nixlore.dev>
In-Reply-To: <167255@nixpkgs.nixlore.dev>
References: <167255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167255#issuecomment-1088604640
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR is not at fault, apparently.  It looks the same with 98 from commit directly preceding this PR (`/nix/store/mcl30dl6kxvlc6w1hkdw4wnrawy26yvj-firefox-98.0.2` from Hydra; a couple FF restarts again)

I primarily use 21.11, but I do test new FF versions even on nixpkgs master, so it can't be a very old regression.
