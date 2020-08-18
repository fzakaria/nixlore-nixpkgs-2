From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thunderbird: Enable official branding by default
Date: Tue, 18 Aug 2020 23:25:07 +0000
Message-ID: <94880.c675767508@nixpkgs.nixlore.dev>
In-Reply-To: <94880@nixpkgs.nixlore.dev>
References: <94880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94880#issuecomment-675767508
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wasn't aware still was still somewhat unclear. Thanks @sylvestre  for getting back to as, and thanks @vcunat for doing the revert for now.

Regarding that patch - these seem to be pretty similar to the no-buildconfig patches [we already have for firefox](https://github.com/NixOS/nixpkgs/tree/master/pkgs/applications/networking/browsers/firefox) - and given we build firefox with official branding, I'd assume those have been approved by Mozilla of some sort.

Hopefully this speeds up the review ;-)
