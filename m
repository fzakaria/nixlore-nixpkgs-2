From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.neuron-vim: 2020-10-29 -> 2020-11-11
Date: Thu, 12 Nov 2020 23:20:38 +0000
Message-ID: <103645.c726401243@nixpkgs.nixlore.dev>
In-Reply-To: <103645@nixpkgs.nixlore.dev>
References: <103645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103645#issuecomment-726401243
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for vim plugins, please follow https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/vim.section.md#updating-plugins-in-nixpkgs

Namely, there should be a single `vimPlugins: update` commit which will update all of the vim plugins to their latest
