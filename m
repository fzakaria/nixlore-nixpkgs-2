From: "LouisDK1" <LouisDK1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thunderbird: Enable official branding by default
Date: Fri, 07 Aug 2020 21:34:35 +0000
Message-ID: <94880.c670722199@nixpkgs.nixlore.dev>
In-Reply-To: <94880@nixpkgs.nixlore.dev>
References: <94880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94880#issuecomment-670722199
X-GitHub-Login: LouisDK1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know why this fails:
undefined variable 'enableOfficialBranding' at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/packet-spot-eval-3/pkgs/applications/networking/mailreaders/thunderbird/68.nix:74:1

I'm defining the variable at line 74 so I don't know why I get that error.
