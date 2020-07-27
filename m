From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydra-unstable: 2020-06-23 -> 2020-07-28
Date: Mon, 27 Jul 2020 11:34:51 +0000
Message-ID: <93945.c664343649@nixpkgs.nixlore.dev>
In-Reply-To: <93945@nixpkgs.nixlore.dev>
References: <93945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93945#issuecomment-664343649
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that I'm not talking about removing `hydra`, just `hydra-unstable`. The number of people who *need* to run the bleeding edge is probably pretty small. And if they can't or don't want to use flakes, they can use a git checkout of `hydra` master. (That's what we used to do for `hydra.nixos.org` before flakes.)
