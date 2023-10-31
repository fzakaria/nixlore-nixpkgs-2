From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmuxPlugins.t-smart-tmux-session-manager: init at 2.8.0
Date: Tue, 31 Oct 2023 15:43:00 +0000
Message-ID: <252214.c1787481803@nixpkgs.nixlore.dev>
In-Reply-To: <252214@nixpkgs.nixlore.dev>
References: <252214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252214#issuecomment-1787481803
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, outside of tmux it creates a new session (or loads one if it exists)

Do you use tmux with home-manager? I think adding `t-smart-tmux-session-manager` to `programs.tmux.plugins` didn't add `t` to my path.
