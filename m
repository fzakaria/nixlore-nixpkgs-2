From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cln: fix build on darwin
Date: Fri, 13 May 2022 20:47:10 +0000
Message-ID: <172921.c1126488280@nixpkgs.nixlore.dev>
In-Reply-To: <172921@nixpkgs.nixlore.dev>
References: <172921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172921#issuecomment-1126488280
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 172921` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- echidna
- maude
- tamarin-prover

  1 package failed to build:

- ginac

  2 packages built:

- cln
- cvc4
