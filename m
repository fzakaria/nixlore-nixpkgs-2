From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: nix.sshServe: add write option
Date: Tue, 07 Sep 2021 03:27:18 +0000
Message-ID: <136703.c913963000@nixpkgs.nixlore.dev>
In-Reply-To: <136703@nixpkgs.nixlore.dev>
References: <136703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136703#issuecomment-913963000
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you mean to say that in this case, the alice user needs to be added to the trusted users for this to work ? (whatever user key is in the keys thing).

@MatthewCroughan I guess when you tested, your user was already in the trusted users part ?
