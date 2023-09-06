From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: khard: passthrough.tests are broken
Date: Wed, 06 Sep 2023 21:59:50 +0000
Message-ID: <252813.c1709184406@nixpkgs.nixlore.dev>
In-Reply-To: <252813@nixpkgs.nixlore.dev>
References: <252813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252813#issuecomment-1709184406
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This bug also has the consequence that `nix-shell -p khard --run khard` fails with an error
