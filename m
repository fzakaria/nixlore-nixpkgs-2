From: "renesat" <renesat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] taskwarrior-tui: 0.10.4 -> 0.13.12
Date: Sun, 02 May 2021 13:59:33 +0000
Message-ID: <119806.c830814006@nixpkgs.nixlore.dev>
In-Reply-To: <119806@nixpkgs.nixlore.dev>
References: <119806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119806#issuecomment-830814006
X-GitHub-Login: renesat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we need to do something like
> 
> https://github.com/NixOS/nixpkgs/blob/caba0b6a233503262879e62de7911b8549dce795/pkgs/applications/audio/clerk/default.nix#L24
> otherwise the package will not be in the PATH.

OK. I add taskwarrior to PATH.
