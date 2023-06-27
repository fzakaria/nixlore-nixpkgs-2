From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-mobile: init
Date: Tue, 27 Jun 2023 02:40:09 +0000
Message-ID: <206054.c1608640136@nixpkgs.nixlore.dev>
In-Reply-To: <206054@nixpkgs.nixlore.dev>
References: <206054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206054#issuecomment-1608640136
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hey, looks like we had two parallel implementations of this package out for PR. i notice this PR's at 3.1.0, whereas upstream is at 4.0.2.

@bendlas if you have a moment, care to take a look over [here](https://github.com/NixOS/nixpkgs/pull/121356#issuecomment-1608619585) to weigh in? i just posted a patch there that gets us inline with upstream, but it's a pretty different approach than what just got merged, so i'm not sure the best way to proceed.
