From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.trollius: remove, adjust downstream dependencies
Date: Fri, 30 Apr 2021 07:44:58 +0000
Message-ID: <121094.c829909541@nixpkgs.nixlore.dev>
In-Reply-To: <121094@nixpkgs.nixlore.dev>
References: <121094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121094#issuecomment-829909541
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 Done.
I think the most controversial commit ist the one about limiting autobahn to Python 3. But if there are really still users that need Python 2.7 support, they should simply pin nixpkgs.
