From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlcl: init at 22.3.1
Date: Tue, 29 Nov 2022 10:57:04 +0000
Message-ID: <200617.r1197330698@nixpkgs.nixlore.dev>
In-Reply-To: <200617@nixpkgs.nixlore.dev>
References: <200617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200617#pullrequestreview-1197330698
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```console
[nix-shell:/tmp/pr-200617]$ ./results/sqlcl/bin/sqlcl --help

Bad Option: --help

Oracle SQL Developer Command-Line (SQLcl) help

Usage 1: sql -H | -V

    -H             Displays the SQLcl version and the
                   usage help.
    -V             Displays the SQLcl version.

Usage 2: sql  [<option>] [{ <logon> | /nolog}] [<start>]
```

Reviewed-by: PedroHLC <PedroHLC@users.noreply.github.com>
