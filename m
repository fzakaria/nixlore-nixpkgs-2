From: "Marco-Sulla" <Marco-Sulla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python3Packages.frozendict` is failing its tests on darwin
Date: Sun, 21 Nov 2021 20:40:53 +0000
Message-ID: <146765.c974892325@nixpkgs.nixlore.dev>
In-Reply-To: <146765@nixpkgs.nixlore.dev>
References: <146765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146765#issuecomment-974892325
X-GitHub-Login: Marco-Sulla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, I'm the new maintainer of `frozendict`.

I thought that @risicle simply tried to compile `frozendict` on MacOS. It seems on the contrary that it's using this package manager. Can you please print `frozendict.__version__`?
