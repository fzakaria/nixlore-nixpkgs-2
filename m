From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.nvim-treesitter.{grammarToPlugin,grammarPlugins}: init
Date: Wed, 28 Dec 2022 16:02:17 +0000
Message-ID: <207908.c1366756731@nixpkgs.nixlore.dev>
In-Reply-To: <207908@nixpkgs.nixlore.dev>
References: <207908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207908#issuecomment-1366756731
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  and not withGrammar.

yep, I had a typo. I agree that `withGrammars` is a better name than `withPlugins`, but I don't have a strong feeling about it so I just kept the name for backwards compatibility

I am going to close this since it doesn't seem to be needed
