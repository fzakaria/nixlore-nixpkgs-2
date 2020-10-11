From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fritzing: 0.9.3b -> 0.9.4
Date: Sun, 11 Oct 2020 18:30:33 +0000
Message-ID: <98381.c706747451@nixpkgs.nixlore.dev>
In-Reply-To: <98381@nixpkgs.nixlore.dev>
References: <98381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98381#issuecomment-706747451
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this looks to be correctly wrapped, however, I'm unable to open some qt plugins, so it fails to open:

@jonringer could you run it while setting `QT_DEBUG_PLUGINS=1` to shed some light why this happens on your system?
