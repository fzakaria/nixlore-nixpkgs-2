From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Postgres fails to start if locale is not set explicitely
Date: Tue, 26 Jul 2022 12:48:51 +0000
Message-ID: <182798.c1195438632@nixpkgs.nixlore.dev>
In-Reply-To: <182798@nixpkgs.nixlore.dev>
References: <182798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182798#issuecomment-1195438632
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we get the locale from postgres somehow and append it to `i18n.supportedLocales`?

That is on a database level, so I don't think so.
