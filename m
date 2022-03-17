From: "bonds" <bonds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error: file 'REPEAT' was not found in the Nix search path
Date: Thu, 17 Mar 2022 13:10:05 +0000
Message-ID: <163374.c1070908509@nixpkgs.nixlore.dev>
In-Reply-To: <163374@nixpkgs.nixlore.dev>
References: <163374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163374#issuecomment-1070908509
X-GitHub-Login: bonds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That’s right, I’m on MacOS.

> On Mar 17, 2022, at 1:02 AM, ppenguin ***@***.***> wrote:
> 
> 
> @bonds on nixos obviously all files under nix/... are read-only, so how to change the offending ?
> 
> Dunno...I just used vi and ignored the warning that the file was read-only. root can do what he wants. ;)
> 
> @bonds I take it you're not on nixos, there the nix-store itself is read-only (also for root), but the solution of @corngood works like a charm and is probably a more "idiomatic" workaround.
> 
> —
> Reply to this email directly, view it on GitHub, or unsubscribe.
> Triage notifications on the go with GitHub Mobile for iOS or Android. 
> You are receiving this because you were mentioned.
>
