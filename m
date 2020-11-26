From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd timers treat all timezones as UTC
Date: Thu, 26 Nov 2020 17:12:06 +0000
Message-ID: <105049.c734410761@nixpkgs.nixlore.dev>
In-Reply-To: <105049@nixpkgs.nixlore.dev>
References: <105049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105049#issuecomment-734410761
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that if I specify a timezone that doesn't exist, I get an error on activation. So presumably it can find the timezone info, it just doesn't respect it.
