From: "Steven0351" <Steven0351@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chez-racket: init at 2021-12-11
Date: Thu, 23 Dec 2021 01:32:39 +0000
Message-ID: <131833.c999979231@nixpkgs.nixlore.dev>
In-Reply-To: <131833@nixpkgs.nixlore.dev>
References: <131833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131833#issuecomment-999979231
X-GitHub-Login: Steven0351
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package builds for aarch64-darwin but does not run:
```
[nix-shell:~/.cache/nixpkgs-review/pr-131833]$ ./results/chez-racket/bin/scheme
Killed: 9
```
