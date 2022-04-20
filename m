From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flask-security-too: 4.1.3 -> 4.1.4
Date: Wed, 20 Apr 2022 12:37:44 +0000
Message-ID: <169434.c1103883207@nixpkgs.nixlore.dev>
In-Reply-To: <169434@nixpkgs.nixlore.dev>
References: <169434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169434#issuecomment-1103883207
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nixpkgs-review will throw an error due to pgadmin4 failing to build. This is unrelated and fixed in https://github.com/NixOS/nixpkgs/pull/169370

Apparently not.

Result of `nixpkgs-review pr 169434` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built:

- pgadmin4
- python310Packages.flask-security-too
- python39Packages.flask-security-too
