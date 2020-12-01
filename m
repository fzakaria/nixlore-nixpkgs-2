From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bintools-wrapper change causes builds to fail on darwin - ld: Assertion failed
Date: Tue, 01 Dec 2020 10:59:59 +0000
Message-ID: <105573.c736417186@nixpkgs.nixlore.dev>
In-Reply-To: <105573@nixpkgs.nixlore.dev>
References: <105573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105573#issuecomment-736417186
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On staging-next, it failed in this build first: https://hydra.nixos.org/build/130716618 (2020-11-18 16:22:16), and in the builds that followed: https://hydra.nixos.org/build/130716618/evals

[986c2d to 77ff58](https://hydra.nixos.org/api/scmdiff?rev2=77ff58e55efc13ac2f9722220ba316838ea7640c&uri=https%3A%2F%2Fgithub.com%2FNixOS%2Fnixpkgs.git&branch=&rev1=986c2d36da97856f392dd66d265b7646b32fa3b9&type=git)
