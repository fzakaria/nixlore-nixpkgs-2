From: "WizardUli" <WizardUli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] avrlibc: build faster, make attiny devices work
Date: Sat, 02 Dec 2023 18:05:59 +0000
Message-ID: <220442.c1837218145@nixpkgs.nixlore.dev>
In-Reply-To: <220442@nixpkgs.nixlore.dev>
References: <220442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220442#issuecomment-1837218145
X-GitHub-Login: WizardUli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it worked when we last tested it, but we've since given up entirely on avr devices (and _all_ of our programmers broke, so we can't even test the outputs any more) :/

AFAIK AVR architecture is so legacy (and with exuberant prices) that even GCC is considering dropping support altogether in newer versions.
