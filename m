From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kernel: Switch to ZSTD compression & manual-config.nix improvements
Date: Wed, 09 Dec 2020 16:05:46 +0000
Message-ID: <105777.c741872264@nixpkgs.nixlore.dev>
In-Reply-To: <105777@nixpkgs.nixlore.dev>
References: <105777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105777#issuecomment-741872264
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Users don't directly benefit from this change and it causes a moderate number of rebuilds, I think staging is appropriate.
