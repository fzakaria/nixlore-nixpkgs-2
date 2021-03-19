From: "adrianparvino" <adrianparvino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/systemd: Handle template overrides"
Date: Fri, 19 Mar 2021 10:19:10 +0000
Message-ID: <116823.c802716791@nixpkgs.nixlore.dev>
In-Reply-To: <116823@nixpkgs.nixlore.dev>
References: <116823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116823#issuecomment-802716791
X-GitHub-Login: adrianparvino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for this. I'm also investigating this myself. The `container` module doesn't seem to handle having template overrides well.
