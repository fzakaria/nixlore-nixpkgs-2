From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _1password-gui-beta: 8.8.0-165.BETA -> 8.8.0-215.BETA
Date: Mon, 11 Jul 2022 03:53:17 +0000
Message-ID: <181004.c1179936742@nixpkgs.nixlore.dev>
In-Reply-To: <181004@nixpkgs.nixlore.dev>
References: <181004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181004#issuecomment-1179936742
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM, we should adapt the non-beta version with this improvement as well and we could generalize the two files (because only minor changes). Also we should add an update-script according to the non-beta package (https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/misc/1password-gui/update.sh)
