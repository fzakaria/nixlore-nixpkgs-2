From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gnome: enable platform integration for Qt
Date: Wed, 29 Sep 2021 18:23:46 +0000
Message-ID: <136071.c930432596@nixpkgs.nixlore.dev>
In-Reply-To: <136071@nixpkgs.nixlore.dev>
References: <136071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136071#issuecomment-930432596
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder if an official setting key for that would be recognized:

Well, gtk developers like dbus, Qt developers seem to prefer ini configs...

> Maybe that could be fixed in qt5ct or some other component?

It's an one line patch for the configurator, but the fact qt5ct hosts on sourceforge turns submitting the patch into a quest.
