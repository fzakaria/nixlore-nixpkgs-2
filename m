From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pulumi, pulumiPackages.pulumi-language-python: 3.48.0 -> 3.49.0
Date: Tue, 13 Dec 2022 23:21:48 +0000
Message-ID: <205951.c1350024711@nixpkgs.nixlore.dev>
In-Reply-To: <205951@nixpkgs.nixlore.dev>
References: <205951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205951#issuecomment-1350024711
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird, builds just fine on my machine:

```
nix build .#legacyPackages.x86_64-darwin.pulumi -L
```
