From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Added support to create uboot for orangepi zero2
Date: Fri, 04 Jun 2021 22:14:09 +0000
Message-ID: <124440.c855038402@nixpkgs.nixlore.dev>
In-Reply-To: <124440@nixpkgs.nixlore.dev>
References: <124440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124440#issuecomment-855038402
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The changes here seems alright, one issue though, the commits :)

We'll neeed two distinct **commits**, with those titles/first lines

 - armTrustedFirmwareAllwinnerH616: init
 - ubootOrangePiZero2: init

Do you have someone (else) you can ask for help about learning about git interactive rebase, so you can cleanup the history in a proper way? I guess if your a good autodidact you can also search online about git interactive rebase.
