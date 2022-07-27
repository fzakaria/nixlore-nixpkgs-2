From: "sbruder" <sbruder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update nrfutil and dependencies.
Date: Wed, 27 Jul 2022 13:28:15 +0000
Message-ID: <180075.c1196763806@nixpkgs.nixlore.dev>
In-Reply-To: <180075@nixpkgs.nixlore.dev>
References: <180075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180075#issuecomment-1196763806
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing I noticed is that the commit messages don’t conform to [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), so you would write `nrfutil: 6.1.3 -> 6.1.6` instead of `Bump nrfutil version.`.

I don’t have any hardware to test this with, but superficially (= without testing the hardware) it works with the new version of pynitrokey.
