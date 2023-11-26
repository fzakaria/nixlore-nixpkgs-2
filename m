From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/installation-device: replace wpa_supplicant by iwd
Date: Sun, 26 Nov 2023 18:23:17 +0000
Message-ID: <105561.c1826861005@nixpkgs.nixlore.dev>
In-Reply-To: <105561@nixpkgs.nixlore.dev>
References: <105561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105561#issuecomment-1826861005
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gnome and Plasma use NetworkingManager which booth require wpa_supplicant. I don't think we should use something different in the smaller iso.

I am inclined to close this.
