From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vimPlugins.nvim-treesitter: follow up to #198606
Date: Wed, 02 Nov 2022 01:36:17 +0000
Message-ID: <199081.c1299434547@nixpkgs.nixlore.dev>
In-Reply-To: <199081@nixpkgs.nixlore.dev>
References: <199081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199081#issuecomment-1299434547
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there is a little too much `lib.*`s now, im wondering if i should just add an `inherit (lib)`
