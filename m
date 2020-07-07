From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-install: error out if $mountPoint has bad permissions
Date: Tue, 07 Jul 2020 22:36:50 +0000
Message-ID: <90431.c655172285@nixpkgs.nixlore.dev>
In-Reply-To: <90431@nixpkgs.nixlore.dev>
References: <90431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90431#issuecomment-655172285
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I'm not mistaken, this broke nixos-unstable: https://hydra.nixos.org/build/123682920 (https://hydra.nixos.org/build/123683808). Seems like something needs to be fixed in the ova or ova builder.
