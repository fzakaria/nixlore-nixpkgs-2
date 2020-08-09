From: "mikefaille" <mikefaille@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tanka: init at v0.11.1
Date: Sun, 09 Aug 2020 22:32:46 +0000
Message-ID: <94659.c671108796@nixpkgs.nixlore.dev>
In-Reply-To: <94659@nixpkgs.nixlore.dev>
References: <94659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94659#issuecomment-671108796
X-GitHub-Login: mikefaille
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danieldk  Yes, I would try, It seems it injects `complete -C /nix/store/r7gdn4z1c7wc4xznwvy7cs0bllqx8bda-tanka-0.11.1/bin/tk tk`
on ~/.bashrc when we type `tk complete`
