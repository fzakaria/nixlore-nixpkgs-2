From: "ari-becker" <ari-becker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] android-studio: add e2fsprogs dependency
Date: Fri, 06 May 2022 04:35:42 +0000
Message-ID: <171356.c1119252656@nixpkgs.nixlore.dev>
In-Reply-To: <171356@nixpkgs.nixlore.dev>
References: <171356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171356#issuecomment-1119252656
X-GitHub-Login: ari-becker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like @GrahamcOfBorg is refusing to evaluate because `android-studio` has a non-free license: https://logs.nix.ci/?attempt_id=cbf654d8-c811-4d85-94af-88f04feea553&key=nixos%2Fnixpkgs.171356

I don't have write access to the repository to merge this. How can we proceed?
@alapshin ? (tagged because maintainer)
@grahamc ? (tagged because ofborg doesn't make it clear how to proceed)
