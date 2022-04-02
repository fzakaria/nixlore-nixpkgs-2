From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zathura: init
Date: Sat, 02 Apr 2022 14:08:19 +0000
Message-ID: <166709.c1086648568@nixpkgs.nixlore.dev>
In-Reply-To: <166709@nixpkgs.nixlore.dev>
References: <166709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166709#issuecomment-1086648568
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Alexnortung It's not specific to your PR, sorry it falls on you ^^  the code duplication between home-manager and nixpkgs concerns me, especially if it deals with something non-fundamental like a pdf-reader, wouldn't it be simpler to install it though the home-manager module ?
