From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kicad: 7.0.7 -> 7.0.7
Date: Sat, 23 Sep 2023 00:48:30 +0000
Message-ID: <256786.c1732153087@nixpkgs.nixlore.dev>
In-Reply-To: <256786@nixpkgs.nixlore.dev>
References: <256786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256786#issuecomment-1732153087
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the bad commit message is probably due to me not knowing about `UPDATE_NIX_PNAME` and expected output of an update script
(only found this today here https://nixos.org/manual/nixpkgs/unstable/#special-variables)

my update script was intended to be run manually with arguments for which output to update and defaults to `kicad-unstable`

i'll look into using the update features :)
