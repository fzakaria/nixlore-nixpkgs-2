From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: catppuccin-nvim plugin no longer works
Date: Tue, 21 Feb 2023 11:09:45 +0000
Message-ID: <217490.c1438293458@nixpkgs.nixlore.dev>
In-Reply-To: <217490@nixpkgs.nixlore.dev>
References: <217490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217490#issuecomment-1438293458
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On further inspection of the upstream repo, it seems that [this commit](https://github.com/catppuccin/nvim/commit/b0ab85552b0f60ab7a0aa46f432e709c124f8153) is what broke the plugin here.
