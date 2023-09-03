From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.perlnavigator: init at 0.6.0
Date: Sun, 03 Sep 2023 00:00:56 +0000
Message-ID: <252821.c1703967287@nixpkgs.nixlore.dev>
In-Reply-To: <252821@nixpkgs.nixlore.dev>
References: <252821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252821#issuecomment-1703967287
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we switch to a derivation using buildNpmPackage?

To be honest with you, I have no idea. Basically what I did to package this was pick ideas from some other LSPs (`nodePackages.{bash,yaml}-language-server`) I use with Helix. Is it the common standard now?
