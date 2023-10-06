From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin.builder: Example flake throws `both null and not null` error on `system.nixos.revision`
Date: Fri, 06 Oct 2023 18:58:04 +0000
Message-ID: <229542.c1751275997@nixpkgs.nixlore.dev>
In-Reply-To: <229542@nixpkgs.nixlore.dev>
References: <229542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229542#issuecomment-1751275997
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still doesn't work for me:
`error: a 'x86_64-linux' with features {} is required to build '/nix/store/pvbyf17zrrasf48wncdkgbfjd3pplbpv-append-initrd-secrets.drv', but I am a 'x86_64-darwin' with features {benchmark, big-parallel, nixos-test}`
