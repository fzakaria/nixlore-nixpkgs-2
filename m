From: "Mattherix" <Mattherix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.emoji-selector: 19 -> 20
Date: Thu, 10 Jun 2021 17:35:23 +0000
Message-ID: <124773.r681074445@nixpkgs.nixlore.dev>
In-Reply-To: <124773@nixpkgs.nixlore.dev>
References: <124773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124773#pullrequestreview-681074445
X-GitHub-Login: Mattherix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I build this package on nixos 21-05 but there is no support for gnome 40. 

You can get basic functionality by editing the metadata file (https://github.com/maoschanz/emoji-selector-for-gnome/pull/149#issuecomment-823044494)
The only thing that does not works is the settings menu.

Support, for gnome 40, have be added  by frandieguez and approved by maoshanz (the main maintainer) in maoschanz/emoji-selector-for-gnome#149
The extension works perfectly but has not been merged. 

This PR should no be merged yet.
