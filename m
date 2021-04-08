From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.webexteamssdk: init at 1.6
Date: Thu, 08 Apr 2021 16:35:45 +0000
Message-ID: <118809.c815970910@nixpkgs.nixlore.dev>
In-Reply-To: <118809@nixpkgs.nixlore.dev>
References: <118809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118809#issuecomment-815970910
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like there is a bug in the detection of the [tests](https://github.com/home-assistant/core/tree/dev/homeassistant/components/cisco_webex_teams?rgh-link-date=2021-04-08T12%3A40%3A47Z) (#118703).

There is no `tests/components/cisco_webex_teams`, so the error is correct. See https://github.com/home-assistant/core/tree/2021.4.0/tests/components.
