From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] modem-manager-gui: 0.0.19.1 -> 0.0.20
Date: Thu, 27 Aug 2020 00:56:31 +0000
Message-ID: <96418.r476259955@nixpkgs.nixlore.dev>
In-Reply-To: <96418@nixpkgs.nixlore.dev>
References: <96418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96418#pullrequestreview-476259955
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'm seeing this uses libappindicator-gtk3 which is dead.  see https://github.com/NixOS/nixpkgs/issues/96420. I did confirm in the changelog that it supports it http://hg.code.sf.net/p/modem-manager-gui/code/file/tip/Changelog#l5
