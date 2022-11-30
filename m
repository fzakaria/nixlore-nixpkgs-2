From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] noto-fonts-lgc-plus: init at 20201206-phase3
Date: Wed, 30 Nov 2022 13:46:00 +0000
Message-ID: <201951.c1332174832@nixpkgs.nixlore.dev>
In-Reply-To: <201951@nixpkgs.nixlore.dev>
References: <201951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201951#issuecomment-1332174832
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> At best you could do a switch for plasma, which defaults to some logic based on `i18n.defaultLocale` / `i18n.supportedLocales`, and use that to decide if -uncommon should be installed. I think doing per-locale packages would be overkill.

i18n has nothing to do with different languages the browser could display and selecting fonts based on that does not make much sense.
