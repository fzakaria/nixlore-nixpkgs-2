From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Changing from 22.11 to 23.05 has broken libGL
Date: Fri, 16 Jun 2023 16:18:25 +0000
Message-ID: <237938.c1594937170@nixpkgs.nixlore.dev>
In-Reply-To: <237938@nixpkgs.nixlore.dev>
References: <237938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237938#issuecomment-1594937170
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make sure you dont have any nix-env or nix profile packages for root or for user

And remove the channels or pin to flake rev
