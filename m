From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/x11: refactor XKB options into a single attrset
Date: Mon, 09 Oct 2023 08:17:22 +0000
Message-ID: <259891.c1752537749@nixpkgs.nixlore.dev>
In-Reply-To: <259891@nixpkgs.nixlore.dev>
References: <259891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259891#issuecomment-1752537749
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > services.xserver.layout is an XKB option, but this is not obvious from its name. Putting it with the other XKB options clarifies this.
> 
> It makes sense to me, though I don't think the average user knows what XKB is.

I'm ~flattered~ surprised you think of me as not an average user. :wink:
