From: "jsravn" <jsravn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.pop-shell: init
Date: Fri, 17 Dec 2021 13:51:58 +0000
Message-ID: <147542.c996738473@nixpkgs.nixlore.dev>
In-Reply-To: <147542@nixpkgs.nixlore.dev>
References: <147542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147542#issuecomment-996738473
X-GitHub-Login: jsravn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for this! Testing it out, it all seems to work, however the default keybindings seem to be missing for a bunch of things (like super-m for maximize). Seems like scripts/configure.sh needs to be run as well, or something like it.
