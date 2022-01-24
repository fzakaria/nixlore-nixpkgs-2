From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] theLoungePlugins: recurseIntoAttrs
Date: Mon, 24 Jan 2022 18:09:10 +0000
Message-ID: <154943.r861342323@nixpkgs.nixlore.dev>
In-Reply-To: <154943@nixpkgs.nixlore.dev>
References: <154943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154943#pullrequestreview-861342323
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM :+1:

Result of `nixpkgs-review pr 154943` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- theLoungePlugins.plugins.closepms
- theLoungePlugins.plugins.giphy
- theLoungePlugins.themes.flat-blue
- theLoungePlugins.themes.flat-dark

  35 packages built:

- theLoungePlugins.plugins.shortcuts
- theLoungePlugins.themes.abyss
- theLoungePlugins.themes.amoled
- theLoungePlugins.themes.amoled-sourcecodepro
- theLoungePlugins.themes.bdefault
- theLoungePlugins.themes.bmorning
- theLoungePlugins.themes.chord
- theLoungePlugins.themes.classic
- theLoungePlugins.themes.common
- theLoungePlugins.themes.crypto
- theLoungePlugins.themes.discordapp
- theLoungePlugins.themes.dracula
- theLoungePlugins.themes.dracula-official
- theLoungePlugins.themes.gruvbox
- theLoungePlugins.themes.hexified
- theLoungePlugins.themes.ion
- theLoungePlugins.themes.light
- theLoungePlugins.themes.midnight
- theLoungePlugins.themes.mininapse
- theLoungePlugins.themes.monokai-console
- theLoungePlugins.themes.mortified
- theLoungePlugins.themes.neuron-fork
- theLoungePlugins.themes.new-morning
- theLoungePlugins.themes.new-morning-compact
- theLoungePlugins.themes.nologo
- theLoungePlugins.themes.nord
- theLoungePlugins.themes.onedark
- theLoungePlugins.themes.purplenight
- theLoungePlugins.themes.scoutlink
- theLoungePlugins.themes.seraphimrp
- theLoungePlugins.themes.solarized
- theLoungePlugins.themes.solarized-fork-monospace
- theLoungePlugins.themes.zenburn
- theLoungePlugins.themes.zenburn-monospace
- theLoungePlugins.themes.zenburn-sourcecodepro

Failures seem to be unrelated to this PR.

Reviewed-by: IvarWithoutBones <IvarWithoutBones@users.noreply.github.com>
