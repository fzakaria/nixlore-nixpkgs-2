From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kitty leaks packages into system environment
Date: Mon, 09 May 2022 00:49:22 +0000
Message-ID: <171972.c1120524674@nixpkgs.nixlore.dev>
In-Reply-To: <171972@nixpkgs.nixlore.dev>
References: <171972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171972#issuecomment-1120524674
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, systemd-run seems interesting and could work, however trying to recreate a proper user environment inside that seems... painful.
