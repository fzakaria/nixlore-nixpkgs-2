From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Stdenv setup test
Date: Wed, 18 Aug 2021 15:44:00 +0000
Message-ID: <132490.c901222631@nixpkgs.nixlore.dev>
In-Reply-To: <132490@nixpkgs.nixlore.dev>
References: <132490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132490#issuecomment-901222631
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c If this gets accepted to merge, I will not include the change around the .times at all.
I think it's going through a file because the `times` command is two lines. A separator just on white space doesn't work so well anymore. I'm going to just close that PR altogether.
