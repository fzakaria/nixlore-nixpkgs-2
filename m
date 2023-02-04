From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireplumber: assert hsphfpd to be disabled
Date: Sat, 04 Feb 2023 14:57:11 +0000
Message-ID: <206042.c1416774426@nixpkgs.nixlore.dev>
In-Reply-To: <206042@nixpkgs.nixlore.dev>
References: <206042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206042#issuecomment-1416774426
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

RIght, but we should at least refer to it in the documentation of `services.pipewire.wireplumber.enable`, so people are aware they (currently) also need to set that to get battery status etc.
