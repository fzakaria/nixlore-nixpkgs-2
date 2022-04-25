From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: 2.35.3 -> 2.36.0
Date: Mon, 25 Apr 2022 16:10:24 +0000
Message-ID: <169223.c1108769780@nixpkgs.nixlore.dev>
In-Reply-To: <169223@nixpkgs.nixlore.dev>
References: <169223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169223#issuecomment-1108769780
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It won't build on aarch64-darwin: https://hydra.nixos.org/build/174700755

Maybe a simple addition of a dependency will suffice; say could someone from @NixOS/darwin-maintainers have a look?
