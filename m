From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: remove parser directory
Date: Thu, 24 Nov 2022 18:16:12 +0000
Message-ID: <202196.c1326753698@nixpkgs.nixlore.dev>
In-Reply-To: <202196@nixpkgs.nixlore.dev>
References: <202196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202196#issuecomment-1326753698
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did this because nvim-treesitter was broken for some people after https://github.com/NixOS/nixpkgs/pull/198606 (see https://github.com/NixOS/nixpkgs/issues/189838#issuecomment-1322135482)
even though this doesn't seem to be the reason the problem was caused, I did this just to make sure, hopefully this wouldn't change anything for everyone else
