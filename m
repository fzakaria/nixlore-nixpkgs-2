From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: relax dependencies
Date: Thu, 02 Dec 2021 04:33:43 +0000
Message-ID: <147483.c984284485@nixpkgs.nixlore.dev>
In-Reply-To: <147483@nixpkgs.nixlore.dev>
References: <147483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147483#issuecomment-984284485
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we can, within `home-assistant`, override aiohttp and async_timeout to make it work again? https://github.com/NixOS/nixpkgs/pull/148242
