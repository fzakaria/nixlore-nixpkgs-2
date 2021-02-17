From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] podman: install systemd files
Date: Wed, 17 Feb 2021 06:33:27 +0000
Message-ID: <113045.c780338067@nixpkgs.nixlore.dev>
In-Reply-To: <113045@nixpkgs.nixlore.dev>
References: <113045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113045#issuecomment-780338067
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I meant having it set properly in the .service file but as we have support for overriding the package in the module, we will need to set it anyway. So we can ignore it I guess.
