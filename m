From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pysychonaut: init at 0.6.0
Date: Mon, 28 Dec 2020 02:10:03 +0000
Message-ID: <101063.c751549055@nixpkgs.nixlore.dev>
In-Reply-To: <101063@nixpkgs.nixlore.dev>
References: <101063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101063#issuecomment-751549055
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 101063` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built:

- python27Packages.pysychonaut
- python37Packages.pysychonaut
- python38Packages.pysychonaut

python38Packages.pysychonaut.log
121:Ran 0 tests in 0.000s

python37Packages.pysychonaut.log
121:Ran 0 tests in 0.000s

python27Packages.pysychonaut.log
121:Ran 0 tests in 0.000s

Please add ``doCheck = false;``.
