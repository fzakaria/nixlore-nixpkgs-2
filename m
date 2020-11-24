From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sssd: fix build on glibc-2.32
Date: Tue, 24 Nov 2020 17:59:09 +0000
Message-ID: <104774.c733142650@nixpkgs.nixlore.dev>
In-Reply-To: <104774@nixpkgs.nixlore.dev>
References: <104774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104774#issuecomment-733142650
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 104774` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- autofs5

  1 package built:

- sssd

Build failure looks unrelated to this PR. Going to fix it in a separate PR.
