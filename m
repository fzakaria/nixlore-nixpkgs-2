From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Allow IPv6LinkLocalAddressGenerationMode in networkConfig
Date: Thu, 02 Nov 2023 21:24:59 +0000
Message-ID: <207717.r1711267531@nixpkgs.nixlore.dev>
In-Reply-To: <207717@nixpkgs.nixlore.dev>
References: <207717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207717#pullrequestreview-1711267531
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Patch works as advertised.

@jpathy the commit comment does not fit `CONTRIBUTING.md`, which might be why nobody has merged this yet. You could update it to something like:

```
nixos/networkd: allow IPv6LinkLocalAddressGenerationMode in networkConfig
```

Reviewed-by: Majiir <Majiir@users.noreply.github.com>
