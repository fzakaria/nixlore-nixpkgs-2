From: "X9VoiD" <X9VoiD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: broadcom_sta still fails to build (again, again) on kernel 5.18
Date: Mon, 11 Jul 2022 13:54:07 +0000
Message-ID: <177798.c1180439215@nixpkgs.nixlore.dev>
In-Reply-To: <177798@nixpkgs.nixlore.dev>
References: <177798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177798#issuecomment-1180439215
X-GitHub-Login: X9VoiD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry but I can't reproduce the issue on my system. On both 22.05 and unstable branch, using `pkgs.linuxPackages_latest` and `config.boot.kernelPackages.broadcom_sta`.
