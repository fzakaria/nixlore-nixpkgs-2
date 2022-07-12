From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixVersions.nix_2_10: init at 2.10.0
Date: Tue, 12 Jul 2022 10:06:21 +0000
Message-ID: <181180.c1181571956@nixpkgs.nixlore.dev>
In-Reply-To: <181180@nixpkgs.nixlore.dev>
References: <181180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181180#issuecomment-1181571956
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please split into three commits when the blocker is resolved.

1. `nixVersions.nix_2_9: 2.9.1 -> 2.9.2`
2. `nixVersions.nix_2_10: init at <VERSION>`
3. `nix: 2.9 -> 2.10`

I don't know if we actually have a convention for the last one.
cc @lovesegfault
