From: "gabysbrain" <gabysbrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Helvetica Font Source Invalid?
Date: Thu, 02 Sep 2021 10:01:59 +0000
Message-ID: <109582.c911483431@nixpkgs.nixlore.dev>
In-Reply-To: <109582@nixpkgs.nixlore.dev>
References: <109582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109582#issuecomment-911483431
X-GitHub-Login: gabysbrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could the helvetica-neue-lt-std package be removed or at least generate a better error than a 404 when it tries to download the font? 

I ran into this error while doing a nixos-install so it took a while to find the specific package that was causing my build to fail.
