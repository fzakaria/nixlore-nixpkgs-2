From: "mkenigs" <mkenigs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/testing: factor out VM functionality
Date: Tue, 01 Mar 2022 00:27:01 +0000
Message-ID: <139788.c1054847835@nixpkgs.nixlore.dev>
In-Reply-To: <139788@nixpkgs.nixlore.dev>
References: <139788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139788#issuecomment-1054847835
X-GitHub-Login: mkenigs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To summarize some conversation I had a while back with @tfc: this is mostly good to go, but he didn't want to merge it until we have a better idea of what requirements will be for a container subclass. Using containers is related to https://github.com/NixOS/nix/pull/3600/
