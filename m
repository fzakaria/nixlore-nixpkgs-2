From: "fb87" <fb87@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra not able to start after upgrade to 20.03
Date: Sat, 27 Jun 2020 04:33:56 +0000
Message-ID: <91648.c650489785@nixpkgs.nixlore.dev>
In-Reply-To: <91648@nixpkgs.nixlore.dev>
References: <91648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91648#issuecomment-650489785
X-GitHub-Login: fb87
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do need to manually delete `/var/lib/hydra/.db-created` in order to force Hydra to create new database
