From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kodi.packages.arteplussept: init at 1.1.1
Date: Tue, 11 Jan 2022 12:19:38 +0000
Message-ID: <154523.r849091353@nixpkgs.nixlore.dev>
In-Reply-To: <154523@nixpkgs.nixlore.dev>
References: <154523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154523#pullrequestreview-849091353
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for the PR!

> add automatic updates

Anything which has releases on github should automatically be taken care of by the update bot, so you can drop the change to the `orftvthek` addon.

> if you require a separate PR

One PR is fine, but please split your changes up into different commits.

> I tested the plugins and they work on my Linux machine.

Great! Code looks fine :+1: ... though my personal opinion would be to omit the whitespace changes please.
