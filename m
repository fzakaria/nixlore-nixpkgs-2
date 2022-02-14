From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] macvim: 8.2.1719 -> 8.2.3455
Date: Mon, 14 Feb 2022 23:00:23 +0000
Message-ID: <159735.c1039657422@nixpkgs.nixlore.dev>
In-Reply-To: <159735@nixpkgs.nixlore.dev>
References: <159735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159735#issuecomment-1039657422
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@leungbk What do you mean by "color escape sequences would be displayed literally"? I just tried taking your PR and building it with the `fzf-vim` plugin enabled and the `:FZF` command looks fine to me, in both the GUI and the terminal versions.
