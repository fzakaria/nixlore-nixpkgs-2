From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cppcheck: fix broken hash
Date: Thu, 03 Nov 2022 23:43:15 +0000
Message-ID: <198938.c1302796321@nixpkgs.nixlore.dev>
In-Reply-To: <198938@nixpkgs.nixlore.dev>
References: <198938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198938#issuecomment-1302796321
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works for me with flakes. Try doing:

```
nix-channel --update
sudo nix-channel --update
```
