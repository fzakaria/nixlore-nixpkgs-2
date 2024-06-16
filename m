From: "balintbarna" <balintbarna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Collabora Online Development Edition & Nextcloud support
Date: Sun, 16 Jun 2024 10:58:35 +0000
Message-ID: <218878.c2171433533@nixpkgs.nixlore.dev>
In-Reply-To: <218878@nixpkgs.nixlore.dev>
References: <218878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218878#issuecomment-2171433533
X-GitHub-Login: balintbarna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding my +1, I'm running a Nextcloud server on a Hetzner VPS and a network mounted Storage Box. Everything works perfectly and my setup is not too complicated, however the OCI container for Collabora CODE takes up 2GB of my scarce SSD space and I assume it's not as efficient on RAM and CPU either. If I could easily add a Nix packaged alternative with 2-3 lines of configuration to my NixOS container on the VPS it could make it much leaner.
