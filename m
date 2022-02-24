From: "ners" <ners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vimPlugins: update, add nvim-lightline-lsp and lightline-lsp
Date: Thu, 24 Feb 2022 09:32:59 +0000
Message-ID: <161562.c1049659657@nixpkgs.nixlore.dev>
In-Reply-To: <161562@nixpkgs.nixlore.dev>
References: <161562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161562#issuecomment-1049659657
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The replacement of the surround-nvim plugin is already handled in #161371, without any changes to the Python. Please remove changes that are not relevant to the plugins you are adding, to avoid merge conflicts.
Please also specify the platforms you've tested these on, and maybe say if the plugins work.
