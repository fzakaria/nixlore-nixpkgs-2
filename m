From: "Weathercold" <Weathercold@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/installation-device: replace wpa_supplicant by iwd
Date: Thu, 30 Nov 2023 15:55:12 +0000
Message-ID: <105561.c1834048949@nixpkgs.nixlore.dev>
In-Reply-To: <105561@nixpkgs.nixlore.dev>
References: <105561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105561#issuecomment-1834048949
X-GitHub-Login: Weathercold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Gnome and Plasma use NetworkingManager which booth require wpa_supplicant.

Can’t NetworkManager use the iwd backend on Gnome and Plasma? (although it’s still experimental)
