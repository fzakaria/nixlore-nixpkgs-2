From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gopls: don't build integration tests or documentation generator
Date: Sun, 25 Oct 2020 12:55:49 +0000
Message-ID: <101641.r516356426@nixpkgs.nixlore.dev>
In-Reply-To: <101641@nixpkgs.nixlore.dev>
References: <101641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101641#pullrequestreview-516356426
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I did a quick research and I think ``vimPlugins.vim-go`` which depends on gopls does not require those binaries.

Reviewed-by: SuperSandro2000 <SuperSandro2000@users.noreply.github.com>
