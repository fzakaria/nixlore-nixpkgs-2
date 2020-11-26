From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd timers treat all timezones as UTC
Date: Thu, 26 Nov 2020 17:08:32 +0000
Message-ID: <105049.c734409400@nixpkgs.nixlore.dev>
In-Reply-To: <105049@nixpkgs.nixlore.dev>
References: <105049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105049#issuecomment-734409400
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe our patch in `0009-Change-usr-share-zoneinfo-to-etc-zoneinfo.patch` (from https://github.com/NixOS/nixpkgs/issues/80038#issuecomment-699660256) isn't sufficient and this needs to be patched in another location, too?
