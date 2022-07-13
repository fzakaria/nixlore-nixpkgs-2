From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mapnik: 3.1.0 -> unstable-2022-04-14
Date: Wed, 13 Jul 2022 15:12:18 +0000
Message-ID: <146039.c1183350013@nixpkgs.nixlore.dev>
In-Reply-To: <146039@nixpkgs.nixlore.dev>
References: <146039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146039#issuecomment-1183350013
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed the import by using the same version of PROJ for mapnik and python-mapnik.
Python-mapnik's tests are still failing and I lack the time to fix them.
