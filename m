From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Systemd stage 1 networkd
Date: Mon, 18 Apr 2022 08:42:28 +0000
Message-ID: <169116.r944190021@nixpkgs.nixlore.dev>
In-Reply-To: <169116@nixpkgs.nixlore.dev>
References: <169116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169116#pullrequestreview-944190021
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't quite understand why we can't just also ship all `.network` and `.netdev` files in the initrd. Did you run into troubles when doing that?
