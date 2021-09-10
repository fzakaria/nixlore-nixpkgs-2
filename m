From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vimPlugins.markdown-preview-nvim not working
Date: Fri, 10 Sep 2021 09:11:46 +0000
Message-ID: <137239.c916756104@nixpkgs.nixlore.dev>
In-Reply-To: <137239@nixpkgs.nixlore.dev>
References: <137239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137239#issuecomment-916756104
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there are a few plugins that regularly break (unicode.vim too). Whoever tackles this it would be nice to add a checkPhase (see https://github.com/NixOS/nixpkgs/pull/117285 for inspiration).
