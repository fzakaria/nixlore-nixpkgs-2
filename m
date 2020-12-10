From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] steam: fix paradox launchers, and electron apps
Date: Thu, 10 Dec 2020 02:17:20 +0000
Message-ID: <106409.c742190251@nixpkgs.nixlore.dev>
In-Reply-To: <106409@nixpkgs.nixlore.dev>
References: <106409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106409#issuecomment-742190251
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Downgraded Proton to 4.2-9 and now Among Us works again. Still, odd that newer version of Proton don't work at all. They can't find a symbol in glib. Will post a log shortly.
