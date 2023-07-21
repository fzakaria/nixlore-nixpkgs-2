From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nc4nix: apply patch to fix invalid lock entries, update nextcloud packages
Date: Fri, 21 Jul 2023 12:57:34 +0000
Message-ID: <239542.c1645544984@nixpkgs.nixlore.dev>
In-Reply-To: <239542@nixpkgs.nixlore.dev>
References: <239542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239542#issuecomment-1645544984
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@onny that's intended, we skip it on purpose because it's not compatible with v27 (see also my fix for nc4nix).
