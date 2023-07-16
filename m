From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.nvidia-ml-py: 11.525.131 -> 12.535.77
Date: Sun, 16 Jul 2023 19:31:58 +0000
Message-ID: <243686.c1637172039@nixpkgs.nixlore.dev>
In-Reply-To: <243686@nixpkgs.nixlore.dev>
References: <243686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243686#issuecomment-1637172039
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR breaks `nvitop`.
I close it in favor of https://github.com/NixOS/nixpkgs/pull/243845 which ensures `nvitop` builds fine.
