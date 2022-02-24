From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pwgen_secure: fix missing words.txt
Date: Thu, 24 Feb 2022 20:48:51 +0000
Message-ID: <161585.c1050250293@nixpkgs.nixlore.dev>
In-Reply-To: <161585@nixpkgs.nixlore.dev>
References: <161585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161585#issuecomment-1050250293
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@x10an14 try 'github:nixos/nixpkgs/5a91b5d84bb1ca505d0503dc3d06bc3e7307368c#spwgen`. That's the commit hash at the HEAD of the PR branch, you can get it on the commits tab.

edit: That's not the problem, `spwgen` isn't the right attr. It's at `pwgen-secure`.
