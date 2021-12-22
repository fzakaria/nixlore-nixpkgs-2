From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openblas: create symlinks for blas and lapack static archives
Date: Wed, 22 Dec 2021 01:59:04 +0000
Message-ID: <151049.c999223041@nixpkgs.nixlore.dev>
In-Reply-To: <151049@nixpkgs.nixlore.dev>
References: <151049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151049#issuecomment-999223041
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build pkgsMusl.openblas pkgsStatic.openblas openblas

I rebased this on top of `staging`.
