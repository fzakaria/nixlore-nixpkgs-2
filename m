From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnome3: Package all the Gnome extensions
Date: Fri, 26 Feb 2021 14:12:57 +0000
Message-ID: <108414.c786671357@nixpkgs.nixlore.dev>
In-Reply-To: <108414@nixpkgs.nixlore.dev>
References: <108414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108414#issuecomment-786671357
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't quite see what the allow list is good for. I think the number of up to date Gnome extensions will be manageable in the foreseeable future. As Nix evaluation is inherently lazy, overwritten extensions simply won't be evaluated.

Oops, the allow list is simply what people put in their configuration (to build a broken package), and this already exists.
