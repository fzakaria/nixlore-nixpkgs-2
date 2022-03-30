From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postman: add darwin packages
Date: Wed, 30 Mar 2022 13:19:56 +0000
Message-ID: <164697.c1083132195@nixpkgs.nixlore.dev>
In-Reply-To: <164697@nixpkgs.nixlore.dev>
References: <164697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164697#issuecomment-1083132195
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 164697` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- postman

When running `postman --help` (because I figured that'd be a  harmless way to test the binary) the Postman application launched and I could skip the login and got some sort of workspace UI so this seems to work or x86_64-darwin.

LGTM
