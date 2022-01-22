From: "andrewhamon" <andrewhamon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Watchman 4.9 is 4+ years old
Date: Sat, 22 Jan 2022 20:37:15 +0000
Message-ID: <156177.c1019354029@nixpkgs.nixlore.dev>
In-Reply-To: <156177@nixpkgs.nixlore.dev>
References: <156177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156177#issuecomment-1019354029
X-GitHub-Login: andrewhamon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried my hand at upgrading, but I can't yet figure out how to stop it from downloading and building its own deps and instead of using deps provided from nix (boost, openssl, etc). Tried passing them as build inputs but to no avail.
