From: "dbaynard" <dbaynard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libguestfs-appliance: 1.40.1 -> 1.46.0
Date: Wed, 07 Jun 2023 23:57:07 +0000
Message-ID: <226509.c1581668111@nixpkgs.nixlore.dev>
In-Reply-To: <226509@nixpkgs.nixlore.dev>
References: <226509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226509#issuecomment-1581668111
X-GitHub-Login: dbaynard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The platform restriction here is deliberate, I take it?

If there's no reason why this _shouldn't_ be useable on `aarch64-linux` I can make a PR; it certainly _builds_ on that platform.
