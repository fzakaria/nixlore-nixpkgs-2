From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plasma: remove systemdBoot option
Date: Sun, 31 Jul 2022 07:39:18 +0000
Message-ID: <182667.c1200368343@nixpkgs.nixlore.dev>
In-Reply-To: <182667@nixpkgs.nixlore.dev>
References: <182667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182667#issuecomment-1200368343
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, we need some way to clean up the old startkderc before we ship this... Going to close for now and just default the option to true instead.
