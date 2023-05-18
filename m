From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helix: 23.03 -> 23.05
Date: Thu, 18 May 2023 15:54:02 +0000
Message-ID: <232621.c1553265512@nixpkgs.nixlore.dev>
In-Reply-To: <232621@nixpkgs.nixlore.dev>
References: <232621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232621#issuecomment-1553265512
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you also add
`  passthru.updateScript = nix-update-script {};`
