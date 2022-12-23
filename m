From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] uboot: Init ubootLibretechAC, using buildUBootMesonGXL
Date: Fri, 23 Dec 2022 04:34:47 +0000
Message-ID: <119371.c1363607572@nixpkgs.nixlore.dev>
In-Reply-To: <119371@nixpkgs.nixlore.dev>
References: <119371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119371#issuecomment-1363607572
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing in favour of Tow-Boot... and the vendor Platform Firmware. I won't get back to this change set.

Time for some lore: this set of changes, making `buildUBootMesonGXL` and `buildUBootMesonG12A` was influential in the design of Tow-Boot. Working out the family ressemblances and implementing the least repetitive build instructions as I could.
