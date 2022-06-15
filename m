From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.11] vscodium: 1.67.2 -> 1.68.0
Date: Wed, 15 Jun 2022 14:45:51 +0000
Message-ID: <177771.c1156567969@nixpkgs.nixlore.dev>
In-Reply-To: <177771@nixpkgs.nixlore.dev>
References: <177771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177771#issuecomment-1156567969
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg test vscodium.xorg
@ofborg test vscodium.wayland
@ofborg build vscodium
