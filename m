From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PulseAudio doesn't start because of malloc assertion failure after 21.11 update
Date: Fri, 25 Mar 2022 21:28:02 +0000
Message-ID: <165418.c1079447830@nixpkgs.nixlore.dev>
In-Reply-To: <165418@nixpkgs.nixlore.dev>
References: <165418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165418#issuecomment-1079447830
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, for what its worth. I made a vm with kde and pulseaudio and I experience no such issue. ~Are you using a desktop environment or are you using a wm only?~ (this is likely an irrelevant question)

I could propose a quick sanity check. If you create a new user, does the issue translate there as well?
