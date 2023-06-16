From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bug: "coreutils" options not recognized for "du" and "ls" --block-size command
Date: Fri, 16 Jun 2023 15:35:13 +0000
Message-ID: <237975.c1594881501@nixpkgs.nixlore.dev>
In-Reply-To: <237975@nixpkgs.nixlore.dev>
References: <237975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237975#issuecomment-1594881501
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't really understand the difference in behavior when busybox is in `environment.systemPackages` vs `nix-shell` either

> But ok, I could say the problem is solved.

I'll close this issue then
