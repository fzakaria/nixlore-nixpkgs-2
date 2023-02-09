From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] caddy: 2.6.2 -> 2.6.3
Date: Thu, 09 Feb 2023 00:27:17 +0000
Message-ID: <215369.c1423421097@nixpkgs.nixlore.dev>
In-Reply-To: <215369@nixpkgs.nixlore.dev>
References: <215369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215369#issuecomment-1423421097
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests are failing:
```
Error: /nix/store/ix4m0z89l3w75gwfl0d13mj3lvrf3ch2-Caddyfile/Caddyfile:2: Caddyfile input is not formatted
```
And you can split the add maintainer part to its own commit.
