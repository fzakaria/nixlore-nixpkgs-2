From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wayland by default now on KDE (??) + clock broken
Date: Fri, 29 Oct 2021 14:12:39 +0000
Message-ID: <143272.c954778434@nixpkgs.nixlore.dev>
In-Reply-To: <143272@nixpkgs.nixlore.dev>
References: <143272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143272#issuecomment-954778434
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Concerning the clock, I'm not sure what I've that you don't. If it helps, the language of the system is french `i18n.defaultLocale = "fr_FR.UTF-8";`. and in X11 my clock looks like:

I have ``i18n.defaultLocale = "en_US.UTF-8";`` which should be the most standard one...

and ``time.timeZone = "Europe/Berlin";``.
