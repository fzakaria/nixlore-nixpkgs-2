From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Displaylink 55beta evdi v1100
Date: Tue, 11 Jan 2022 23:08:13 +0000
Message-ID: <154647.c1010447532@nixpkgs.nixlore.dev>
In-Reply-To: <154647@nixpkgs.nixlore.dev>
References: <154647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154647#issuecomment-1010447532
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We have already bumped android-udev-rules in [9fd9e5e](https://github.com/NixOS/nixpkgs/commit/9fd9e5e56e1aee370af97731c191c8f7572dcb2a).
> 
> Can you split your `notmuch` patch into a separate PR? It would be nice to test DisplayLink update on a real piece of hardware first given it's a beta.

Sorry these two commits will be removed from here - pushed them in here by accident! (notmuch is cherry-picked from master as I'm on unstable with the new gnupg and were unable to build my system)

Will close #154639 which was meant for the android-udev and cherry-pick this as well - thanks for the hint. Searched for PRs/on the packages page but not looked into master ;)
