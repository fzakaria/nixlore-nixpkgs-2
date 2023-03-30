From: "Minion3665" <Minion3665@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prismlauncher: add support for GameMode
Date: Thu, 30 Mar 2023 14:57:45 +0000
Message-ID: <223908.r1365255959@nixpkgs.nixlore.dev>
In-Reply-To: <223908@nixpkgs.nixlore.dev>
References: <223908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223908#pullrequestreview-1365255959
X-GitHub-Login: Minion3665
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generally good, it might be nice to add an option for this so we can avoid pulling in gamemode for people who don't use it (see suggestions). I think if we do that we should default to true so that it works OOTB for people who do need gamemode support

Otherwise good to go
