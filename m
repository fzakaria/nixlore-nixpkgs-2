From: "jakehamilton" <jakehamilton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Thu, 13 Oct 2022 11:21:20 +0000
Message-ID: <102547.c1277450913@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-1277450913
X-GitHub-Login: jakehamilton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is still the matter of configuring wireplumber via nix, but other than that this issue does indeed seem to have outlived its usefulness.

Have we had any movement on this? I am currently reliant on the media-session options and would need an equivalent system for wireplumber. A few months ago I had started looking into it and I believe that the configuration is mostly compatible, but I could be wrong. If someone has any insight into wireplumber config vs media-session it would be useful to add to this ticket.

I think we should try and get wireplumber up to parity with media-session options-wise since it's already been set as the default. We probably should have done that before making it the default option.
