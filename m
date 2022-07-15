From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: treewide: unify `export HOME=<writable_dir>`
Date: Fri, 15 Jul 2022 20:36:51 +0000
Message-ID: <181428.c1185898018@nixpkgs.nixlore.dev>
In-Reply-To: <181428@nixpkgs.nixlore.dev>
References: <181428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181428#issuecomment-1185898018
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> or maybe stdenv/setup.sh could do it systematically

#dev:nixos.org does not think it's a good idea. build systems should not use $HOME
