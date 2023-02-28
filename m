From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mesa: failed to load iris driver due to glibc
Date: Tue, 28 Feb 2023 11:51:05 +0000
Message-ID: <216361.c1448048602@nixpkgs.nixlore.dev>
In-Reply-To: <216361@nixpkgs.nixlore.dev>
References: <216361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216361#issuecomment-1448048602
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm is this the same problem as https://github.com/NixOS/nixpkgs/issues/218238? The fix there was adding a dependency on gcc.
