From: "timor" <timor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: factor is not runnable
Date: Sun, 01 May 2022 08:58:20 +0000
Message-ID: <136400.c1114175054@nixpkgs.nixlore.dev>
In-Reply-To: <136400@nixpkgs.nixlore.dev>
References: <136400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136400#issuecomment-1114175054
X-GitHub-Login: timor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot reproduce this.

Running `nix-build '<nixpkgs>' -A factor-lang; ./result/bin/factor` works for me as expected on `22.05pre372012.bc41b01dd7a (Quokka)
`
