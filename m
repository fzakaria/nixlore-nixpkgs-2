From: "a99984b1799" <a99984b1799@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discord (ordinary) with openasar doesn't work
Date: Sun, 26 Nov 2023 22:17:50 +0000
Message-ID: <208749.c1826913156@nixpkgs.nixlore.dev>
In-Reply-To: <208749@nixpkgs.nixlore.dev>
References: <208749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208749#issuecomment-1826913156
X-GitHub-Login: a99984b1799
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> openasar isn't $VERY_POPULAR_PROGRAM, it's a unsupported mod.
> 
> Is there anything nixpkgs specific to do here, or is it a upstream documentation issue.
> 
> Anyone can edit the nixos wiki so quirks can be added there.

I agree, I was wrong. I apologise. I don't think there much more we can do here; Nix pulling `discord_desktop_core` itself seems too brittle IMO, so this is up to OpenASAR.
