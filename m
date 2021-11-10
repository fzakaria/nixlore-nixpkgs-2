From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add fortune as the main program
Date: Wed, 10 Nov 2021 07:21:46 +0000
Message-ID: <145316.c964850728@nixpkgs.nixlore.dev>
In-Reply-To: <145316@nixpkgs.nixlore.dev>
References: <145316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145316#issuecomment-964850728
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM
```
$ nix run 'github:aadibajpai/nixpkgs?ref=patch-1'#fortune          
"Love may fail, but courtesy will prevail."
		-- A Kurt Vonnegut fan
$ nix run 'github:aadibajpai/nixpkgs?ref=patch-1'#fortune
Bringing computers into the home won't change either one, but may
revitalize the corner saloon.
```
