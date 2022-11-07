From: "shyim" <shyim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php-parallel-lint: fix build
Date: Mon, 07 Nov 2022 17:21:53 +0000
Message-ID: <200049.c1305942404@nixpkgs.nixlore.dev>
In-Reply-To: <200049@nixpkgs.nixlore.dev>
References: <200049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200049#issuecomment-1305942404
X-GitHub-Login: shyim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lucc The newest version of box requires PHP 8.1 thats the problem 🙈 https://github.com/box-project/box/blame/ca791b8bc39ef13f8bfc09e4b71483ba5c545694/composer.json#L44
