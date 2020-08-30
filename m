From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Teamviewer never connects to its servers
Date: Sun, 30 Aug 2020 09:17:15 +0000
Message-ID: <96633.c683396761@nixpkgs.nixlore.dev>
In-Reply-To: <96633@nixpkgs.nixlore.dev>
References: <96633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96633#issuecomment-683396761
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have only ever gotten it to work, by adding it to my NixOS config (package and `services.teamviewer.enable`) and then restarting it.

It needs its daemon to work basically, but it is a funky setup yes.
