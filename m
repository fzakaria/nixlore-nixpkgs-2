From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZERO Hydra Failures 20.09
Date: Tue, 22 Sep 2020 23:37:17 +0000
Message-ID: <97479.c697037361@nixpkgs.nixlore.dev>
In-Reply-To: <97479@nixpkgs.nixlore.dev>
References: <97479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97479#issuecomment-697037361
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pythonPackages.gipc` looks like it'll be stuck waiting on https://github.com/jgehrcke/gipc/issues/103

(good thing I tried enabling the tests to discover that)
