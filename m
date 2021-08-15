From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catdoc: fix build on darwin
Date: Sun, 15 Aug 2021 20:15:25 +0000
Message-ID: <134141.c899104150@nixpkgs.nixlore.dev>
In-Reply-To: <134141@nixpkgs.nixlore.dev>
References: <134141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134141#issuecomment-899104150
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134141` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.recoll
- recoll (python39Packages.recoll)

  2 packages built:

- catdoc
- catdocx
