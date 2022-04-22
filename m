From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim-ruby: 0.8.1 -> 0.9.0 update some Neovim Ruby gem versions
Date: Fri, 22 Apr 2022 15:36:43 +0000
Message-ID: <169743.c1106633035@nixpkgs.nixlore.dev>
In-Reply-To: <169743@nixpkgs.nixlore.dev>
References: <169743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169743#issuecomment-1106633035
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The plugin is called [SpaceVim](https://github.com/SpaceVim/SpaceVim), and it's like a plugin manager. On startup, it can run various healthchecks, including one for some outdated dependencies. It's not itself a Ruby plugin though and so isn't useful for a test.
