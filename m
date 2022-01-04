From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] many python3Packages unbreak build on python 3.10
Date: Tue, 04 Jan 2022 22:20:13 +0000
Message-ID: <153432.c1005213607@nixpkgs.nixlore.dev>
In-Reply-To: <153432@nixpkgs.nixlore.dev>
References: <153432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153432#issuecomment-1005213607
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

jedi-language-server still fails because the poetry build fails 

@adisbladis what should be done?
https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/jedi-language-server/default.nix
