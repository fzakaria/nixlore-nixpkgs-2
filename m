From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hydra-unstable: 2022-02-07 -> 2022-05-03
Date: Fri, 20 May 2022 05:51:46 +0000
Message-ID: <173218.c1132501066@nixpkgs.nixlore.dev>
In-Reply-To: <173218@nixpkgs.nixlore.dev>
References: <173218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173218#issuecomment-1132501066
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Noting the test fail here for reference:

Failure executing slapadd -F /build/yath-4590-S6UpHp/tmp/EMc9Hr/UWkQCivT0y/slap.d -b dc=example -l /build/yath-4590-S6UpHp/tmp/EMc9Hr/UWkQCivT0y/load.ldif.

Also seeing some 'unexpected EOF', but that's probably nix bugs :(.
