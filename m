From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vgo2nix: mark as not broken as it builds correctly
Date: Tue, 02 Aug 2022 22:59:13 +0000
Message-ID: <184916.c1203293123@nixpkgs.nixlore.dev>
In-Reply-To: <184916@nixpkgs.nixlore.dev>
References: <184916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184916#issuecomment-1203293123
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

same for #184640 where I forgot that the vendor rebuild was the issue which we should probably revert.
