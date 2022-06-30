From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/nextcloud: add extraOptions and secretFile options
Date: Thu, 30 Jun 2022 19:33:52 +0000
Message-ID: <118093.c1171600944@nixpkgs.nixlore.dev>
In-Reply-To: <118093@nixpkgs.nixlore.dev>
References: <118093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118093#issuecomment-1171600944
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The module doesn't have any maintainers but let's bring in the package maintainers. I like this approach, structured configuration is always better than bashing strings together. Once this is merged we can convert the other options to this format.

@schneefux @bachp @globin

@stuebinm if you could update the PR to fix conflicts in the meantime that would be great. If the maintainers don't speak up I think we can merge this.
