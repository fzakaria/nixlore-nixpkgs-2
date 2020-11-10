From: "StephenWithPH" <StephenWithPH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] LAStools: init at 201003
Date: Tue, 10 Nov 2020 18:14:41 +0000
Message-ID: <103253.c724876849@nixpkgs.nixlore.dev>
In-Reply-To: <103253@nixpkgs.nixlore.dev>
References: <103253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103253#issuecomment-724876849
X-GitHub-Login: StephenWithPH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sikmir ...

> Is it different tools than provided by [libLAS](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/libLAS/default.nix)?

Yes... for several reasons that I can tell.

* libLAS [points](https://liblas.org/faq.html#what-is-liblas-s-development-status) towards LAStools
* LAStools [seems to be](https://github.com/LASzip/LASzip/issues/46) the place to get command-line tools like LASzip.
