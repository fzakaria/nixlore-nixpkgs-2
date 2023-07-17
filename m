From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update vimplugins
Date: Mon, 17 Jul 2023 07:11:30 +0000
Message-ID: <243922.c1637496461@nixpkgs.nixlore.dev>
In-Reply-To: <243922@nixpkgs.nixlore.dev>
References: <243922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243922#issuecomment-1637496461
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`vimPlugins.nvim-coverage-lua` fails to build because of a dupicate tag in its documentation.
I have made a PR to fix this upstream: https://github.com/andythigpen/nvim-coverage/pull/29
