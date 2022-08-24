From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] gomod2nix: init at 1.3.0
Date: Wed, 24 Aug 2022 00:19:57 +0000
Message-ID: <188035.c1225017290@nixpkgs.nixlore.dev>
In-Reply-To: <188035@nixpkgs.nixlore.dev>
References: <188035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188035#issuecomment-1225017290
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> With this type of tool people end up checking in an update script wrapping the tool for each package that uses it, can we try to avoid this and make it easier to use for people and bots with some form of generic update method for nix-update, nixpkgs-update, etc?

Yes, that is something that we could add quite easily, though I don't want to block this particular PR on an auto-updater feature.
