From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clickhouse: 20.5.2.7 -> 20.11.4.13
Date: Sun, 06 Dec 2020 04:04:57 +0000
Message-ID: <105968.r545668854@nixpkgs.nixlore.dev>
In-Reply-To: <105968@nixpkgs.nixlore.dev>
References: <105968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105968#pullrequestreview-545668854
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```

[nix-shell:~/.cache/nixpkgs-review/pr-105968]$ ./results/clickhouse/bin/clickhouse local --version
ClickHouse client version 20.11.4.13.

[nix-shell:~/.cache/nixpkgs-review/pr-105968]$ ./results/clickhouse/bin/clickhouse server --version
ClickHouse server version 20.11.4.13.
```

Yup, LG.

Reviewed-by: lukegb <lukegb@users.noreply.github.com>
