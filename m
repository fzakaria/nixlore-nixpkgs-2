From: "cw789" <cw789@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elixir_1_11: init at 1.11.0
Date: Wed, 07 Oct 2020 08:42:18 +0000
Message-ID: <99883.c704787220@nixpkgs.nixlore.dev>
In-Reply-To: <99883@nixpkgs.nixlore.dev>
References: <99883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99883#issuecomment-704787220
X-GitHub-Login: cw789
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested via `nixpkgs-review pr 99883`.
```
2 packages built:
elixir elixir_1_10
```

Execution of `elixir --version` is fine.
```
Erlang/OTP 22 [erts-10.7] [source] [64-bit] [smp:8:8] [ds:8:8:10] [async-threads:1] [hipe]

Elixir 1.11.0 (compiled with Erlang/OTP 22)
```
