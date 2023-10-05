From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] turso-cli: Install shell completions
Date: Thu, 05 Oct 2023 03:17:31 +0000
Message-ID: <259090.c1747973036@nixpkgs.nixlore.dev>
In-Reply-To: <259090@nixpkgs.nixlore.dev>
References: <259090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259090#issuecomment-1747973036
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The log has

```
Error: unknown command "completions" for "turso"
Run 'turso --help' for usage.
Error: unknown command "completions" for "turso"
Run 'turso --help' for usage.
Error: unknown command "completions" for "turso"
Run 'turso --help' for usage.
```

and the files are empty

https://github.com/NixOS/nixpkgs/pull/247099 would catch issues like this
