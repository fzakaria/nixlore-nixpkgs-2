From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] nixos/wireless: make wireless.interfaces mandatory
Date: Mon, 07 Jun 2021 19:02:11 +0000
Message-ID: <125917.c856183945@nixpkgs.nixlore.dev>
In-Reply-To: <125917@nixpkgs.nixlore.dev>
References: <125917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125917#issuecomment-856183945
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer that's what @dasJ meant by "This blocks all channels". Currently at least unstable{,-small} and release-21.05{,-small} cannot advance because of this.
