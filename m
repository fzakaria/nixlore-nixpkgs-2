From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.mypy: 0.961 -> 0.971; python3Packages.mypy_extensions: skip failing test on python311
Date: Tue, 13 Sep 2022 16:41:32 +0000
Message-ID: <191084.c1245671610@nixpkgs.nixlore.dev>
In-Reply-To: <191084@nixpkgs.nixlore.dev>
References: <191084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191084#issuecomment-1245671610
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build python311.pkgs.mypy python311.pkgs.mypy-extensions
