From: "omasanori" <omasanori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.rpy2: 3.2.6 -> 3.3.6, fix test etc.
Date: Tue, 24 Nov 2020 02:51:09 +0000
Message-ID: <101327.c732571860@nixpkgs.nixlore.dev>
In-Reply-To: <101327@nixpkgs.nixlore.dev>
References: <101327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101327#issuecomment-732571860
X-GitHub-Login: omasanori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for testing, @SuperSandro2000!
It seems that `rPackages.lazyeval` failed for some reasons. Would you make a new issue for the package, after `nix-build`ing it?
