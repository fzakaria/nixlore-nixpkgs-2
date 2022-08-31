From: "PlumpMath" <PlumpMath@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Error: nodejs-18.8.0 PermissionError: [Errno 1] Operation not permitted:
Date: Wed, 31 Aug 2022 05:25:10 +0000
Message-ID: <188559.c1232478107@nixpkgs.nixlore.dev>
In-Reply-To: <188559@nixpkgs.nixlore.dev>
References: <188559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188559#issuecomment-1232478107
X-GitHub-Login: PlumpMath
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-store --verify --check-contents --repair
fixed with this thanks thanks.
