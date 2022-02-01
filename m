From: "alexvorobiev" <alexvorobiev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 3B is missing wlan0 interface
Date: Tue, 01 Feb 2022 18:54:20 +0000
Message-ID: <115652.c1027177829@nixpkgs.nixlore.dev>
In-Reply-To: <115652@nixpkgs.nixlore.dev>
References: <115652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115652#issuecomment-1027177829
X-GitHub-Login: alexvorobiev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bachp Does linux 5.16 work with the pinned 2020-12-18 firmware? Which commit of nixpkgs are you using? There is https://github.com/NixOS/nixpkgs/issues/142848 that says that RPi-3 has issues with the recent kernels and nixpkgs.
