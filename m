From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vimPlugins.rainbow-delimiters-nvim: init at 2023-08-25
Date: Fri, 25 Aug 2023 08:26:27 +0000
Message-ID: <251317.c1692969269@nixpkgs.nixlore.dev>
In-Reply-To: <251317@nixpkgs.nixlore.dev>
References: <251317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251317#issuecomment-1692969269
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`vimPlugins.sg-nvim` fails to build because of a duplicate tag in its documentation.
I made a PR upstream: https://github.com/sourcegraph/sg.nvim/pull/100
