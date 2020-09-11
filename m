From: "jeff-hykin" <jeff-hykin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenCV videoio Darwin/Mac issue/discussion
Date: Fri, 11 Sep 2020 18:42:32 +0000
Message-ID: <97575.c691254056@nixpkgs.nixlore.dev>
In-Reply-To: <97575@nixpkgs.nixlore.dev>
References: <97575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97575#issuecomment-691254056
X-GitHub-Login: jeff-hykin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can use an overlay or a nixpkgs checkout with this patch to build with videoio

I was originally attempting to use an overlay. After getting nowhere, I made a [discourse post here](https://discourse.nixos.org/t/overrides-potentially-not-being-applied/8890), which is what redirected me to the nix build. So if you want to help me close that thread, that'd be awesome 😁  cause both me and the person that helped me still don't know how to access/change the `cmakeFlags` from an overlay.
