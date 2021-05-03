From: "ymarkus" <ymarkus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bookstack: 0.31.7 -> 21.04.3 + nixos/bookstack: use umask before echoing & clear cache before starting
Date: Mon, 03 May 2021 14:29:56 +0000
Message-ID: <119325.c831297785@nixpkgs.nixlore.dev>
In-Reply-To: <119325@nixpkgs.nixlore.dev>
References: <119325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119325#issuecomment-831297785
X-GitHub-Login: ymarkus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've bumped the version one further and fixed issue #121293 by using umask before echoing.
