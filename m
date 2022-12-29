From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.sphinxcontrib-tikz: remove hard-coding executable dep paths
Date: Thu, 29 Dec 2022 13:03:00 +0000
Message-ID: <208229.c1367304095@nixpkgs.nixlore.dev>
In-Reply-To: <208229@nixpkgs.nixlore.dev>
References: <208229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208229#issuecomment-1367304095
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These builds were successful:

```
nix-build -A python3Packages.sphinxcontrib-tikz
nix-build -A python3Packages.sphinxcontrib-bayesnet
```
