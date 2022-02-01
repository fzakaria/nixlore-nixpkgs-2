From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/{jitsi-meet,prosody}: Support JWT authentication in Jitsi
Date: Tue, 01 Feb 2022 02:06:07 +0000
Message-ID: <152890.c1026409556@nixpkgs.nixlore.dev>
In-Reply-To: <152890@nixpkgs.nixlore.dev>
References: <152890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152890#issuecomment-1026409556
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Reviewing the prosody side only:
> 
> We should remove any jitsi mention from the default prosody derivation.
> 
> As it is, this PR will enable the jitsi-meet extensions to the stock prosody NixOS module.

Thanks. Wasn't sure what the defaults should be, but I agree. Will make these changes.
