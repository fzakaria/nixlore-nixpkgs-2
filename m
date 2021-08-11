From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hydra-unstable: add missing perl deps
Date: Wed, 11 Aug 2021 10:23:52 +0000
Message-ID: <133482.c896703174@nixpkgs.nixlore.dev>
In-Reply-To: <133482@nixpkgs.nixlore.dev>
References: <133482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133482#issuecomment-896703174
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133482` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  6 packages failed to build:

- perl532Packages.CatalystPluginPrometheusTiny
- perl532Packages.HashSharedMem
- perl532Packages.PrometheusTinyShared
- perl534Packages.CatalystPluginPrometheusTiny
- perl534Packages.HashSharedMem
- perl534Packages.PrometheusTinyShared

  4 packages built:

- perl532Packages.DataRandom
- perl532Packages.PrometheusTiny
- perl534Packages.DataRandom
- perl534Packages.PrometheusTiny
