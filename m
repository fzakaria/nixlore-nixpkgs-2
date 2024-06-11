From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wsl: init at 4.5.0
Date: Tue, 11 Jun 2024 21:16:50 +0000
Message-ID: <260388.c2161611596@nixpkgs.nixlore.dev>
In-Reply-To: <260388@nixpkgs.nixlore.dev>
References: <260388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260388#issuecomment-2161611596
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 260388` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- wsl
```
wsl> Running phase: checkPhase
wsl> panic: runtime error: invalid memory address or nil pointer dereference [recovered]
wsl>    panic: runtime error: invalid memory address or nil pointer dereference
```
