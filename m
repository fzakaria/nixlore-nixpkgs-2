From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.breezy: remove dulwich optional dependency
Date: Thu, 19 Nov 2020 22:44:36 +0000
Message-ID: <104309.c730683558@nixpkgs.nixlore.dev>
In-Reply-To: <104309@nixpkgs.nixlore.dev>
References: <104309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104309#issuecomment-730683558
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so those comments were a lie:
```
$ ../result/bin/bzr init
brz: ERROR: Unable to import library "dulwich": bzr-git: Please install dulwich, https://www.dulwich.io/
```
