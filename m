From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.elixir-tools-nvim: init at 2023-04-20
Date: Fri, 21 Apr 2023 18:49:43 +0000
Message-ID: <227456.c1518218726@nixpkgs.nixlore.dev>
In-Reply-To: <227456@nixpkgs.nixlore.dev>
References: <227456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227456#issuecomment-1518218726
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you have to run the update script afterwards, for instance `pkgs/applications/editors/vim/plugins/update.py --proc 5 --github-token $GITHUB_TOKEN`
