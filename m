From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] treewide: use finalAttrs in all packages I maintain
Date: Tue, 19 Sep 2023 06:53:56 +0000
Message-ID: <255902.c1724929327@nixpkgs.nixlore.dev>
In-Reply-To: <255902@nixpkgs.nixlore.dev>
References: <255902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255902#issuecomment-1724929327
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd prefer something like "use finalAttrs in mkDerivation" over "give stdenv.mkDerivation a function". And for those commits which also touch the formatting, maybe "use finalAttrs in mkDerivation + reformat".

Thanks for the tip, I liked it better too !
