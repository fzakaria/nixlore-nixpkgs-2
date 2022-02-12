From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [21.11] firefox, firefox-bin: 96.0.3 -> 97.0; firefox-esr: 91.5.1esr -> 91.6.0esr
Date: Sat, 12 Feb 2022 08:02:19 +0000
Message-ID: <158663.c1037054450@nixpkgs.nixlore.dev>
In-Reply-To: <158663@nixpkgs.nixlore.dev>
References: <158663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158663#issuecomment-1037054450
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As noone seemed eager to do a workaround that would probably be useful only for a few days, I deferred the part depending on `nss` bump to the `staging-next-21.11` branch.

All combinations pushed to both branches build for me (on x86_64-linux), and I also did some brief testing.
