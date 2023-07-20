From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud: Move options into now freeForm extraOptions
Date: Thu, 20 Jul 2023 18:35:49 +0000
Message-ID: <212430.c1644408195@nixpkgs.nixlore.dev>
In-Reply-To: <212430@nixpkgs.nixlore.dev>
References: <212430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212430#issuecomment-1644408195
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could merge some defaults into extraOptions which could also be overwritten?
Instead of all the description we should reference the upstream documentation. The nextcloud module is already quite big and the cleanup would be nice.
Isn‘t the extraOptions free form already?
