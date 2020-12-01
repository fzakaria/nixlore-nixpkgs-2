From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: setuptools: sdist reproducibility
Date: Tue, 01 Dec 2020 14:47:35 +0000
Message-ID: <105502.c736597896@nixpkgs.nixlore.dev>
In-Reply-To: <105502@nixpkgs.nixlore.dev>
References: <105502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105502#issuecomment-736597896
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That makes it a bit complicated, because distutils is moved out of cpython

How do you mean that? It looks like https://github.com/python/cpython/blob/master/Lib/distutils/archive_util.py is still there? (I'm not too familiar with the ecosystem, might have missed something)
