From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [23.05-unstable] tmux + vim paste bug
Date: Mon, 10 Apr 2023 08:05:16 +0000
Message-ID: <215881.c1501529382@nixpkgs.nixlore.dev>
In-Reply-To: <215881@nixpkgs.nixlore.dev>
References: <215881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215881#issuecomment-1501529382
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I started having the same issue on unstable with foot and vim under wayland (sway). It is not an issue if I ssh into any of my other hosts, but they also do not run on unstable. (```:set paste``` makes no difference either.)
