From: "GeopJr" <GeopJr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shards_0_17: 0.17.2 -> 0.17.3
Date: Mon, 17 Apr 2023 03:28:09 +0000
Message-ID: <226561.c1510641944@nixpkgs.nixlore.dev>
In-Reply-To: <226561@nixpkgs.nixlore.dev>
References: <226561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226561#issuecomment-1510641944
X-GitHub-Login: GeopJr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~darwin x86_64 is having clang issues similar to the crystal: 1.2 -> 1.7 update ones. Clang 11 or clang-wrapper 11 is being used which - I assume - causes the build to fail.~~ or not https://github.com/NixOS/nixpkgs/pull/226932#issuecomment-1513853819 

~~draft until it gets solved~~ seems that it has been fixed(?)
