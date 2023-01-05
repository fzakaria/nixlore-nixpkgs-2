From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] php interpreter: bumps
Date: Thu, 05 Jan 2023 00:49:48 +0000
Message-ID: <208928.c1371601954@nixpkgs.nixlore.dev>
In-Reply-To: <208928@nixpkgs.nixlore.dev>
References: <208928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208928#issuecomment-1371601954
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All the opcache builds are failing for me on a test:

```
GH-9968: Preload crash on non-linked class [tests/gh9968.phpt]
```

aarch64 and x86_64 linux
