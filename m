From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.lens-vim: init at 2020-04-24
Date: Thu, 03 Dec 2020 21:20:03 +0000
Message-ID: <105810.c738325545@nixpkgs.nixlore.dev>
In-Reply-To: <105810@nixpkgs.nixlore.dev>
References: <105810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105810#issuecomment-738325545
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use ``GITHUB_API_TOKEN=$GITHUB_TOKEN ./pkgs/misc/vim-plugins/update.py --proc 10`` to regenerate the file.

Edit: Even with --proc 1 it does not work reliable...

Edit1: Derp. you need to give the token the public_repo scope.
