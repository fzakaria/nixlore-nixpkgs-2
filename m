From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-update-script: add version regex support
Date: Fri, 25 Nov 2022 20:47:38 +0000
Message-ID: <202828.c1327878629@nixpkgs.nixlore.dev>
In-Reply-To: <202828@nixpkgs.nixlore.dev>
References: <202828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202828#issuecomment-1327878629
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See the second commit for an example. Without this, nix-update can't extract the version properly. Why does it defeat its purpose?
