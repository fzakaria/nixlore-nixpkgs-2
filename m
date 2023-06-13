From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc11: 11.3.0 -> 11.4.0
Date: Tue, 13 Jun 2023 21:46:49 +0000
Message-ID: <235728.c1590065973@nixpkgs.nixlore.dev>
In-Reply-To: <235728@nixpkgs.nixlore.dev>
References: <235728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235728#issuecomment-1590065973
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OfBorg says it fails to build on aarch64-darwin while it succeeded on Hydra: https://hydra.nixos.org/job/nixpkgs/trunk/gcc11.aarch64-darwin  (x86_64-darwin seems unclear due to timeout)

Though I'm no darwin fan...
