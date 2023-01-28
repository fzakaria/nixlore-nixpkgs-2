From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireplumber: assert hsphfpd to be disabled
Date: Sat, 28 Jan 2023 09:18:23 +0000
Message-ID: <206042.c1407350667@nixpkgs.nixlore.dev>
In-Reply-To: <206042@nixpkgs.nixlore.dev>
References: <206042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206042#issuecomment-1407350667
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, from my understanding, there's only one thing that can be connected to the socket at the same time.

I'm on the pipewire setup and getting battery status reporting, and some next/prev key presses are also being processed.
