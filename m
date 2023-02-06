From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: matrix-synapse service fails to build on nixos-21.11
Date: Mon, 06 Feb 2023 07:41:35 +0000
Message-ID: <214886.c1418641905@nixpkgs.nixlore.dev>
In-Reply-To: <214886@nixpkgs.nixlore.dev>
References: <214886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214886#issuecomment-1418641905
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

xmlschema 2.1.1 is also not in 22.11. looks like there's some sort of mixup going on? (the merged fix has also not made it to unstable yet, only to unstable-small)
