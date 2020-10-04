From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: borgbackup: Generated start script is broken
Date: Sun, 04 Oct 2020 20:11:31 +0000
Message-ID: <99588.c703309375@nixpkgs.nixlore.dev>
In-Reply-To: <99588@nixpkgs.nixlore.dev>
References: <99588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99588#issuecomment-703309375
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 Nevermind, it's working. I had an unrelated bug in my configuration which made it fail, then tried to debug the script by running it manually, which - like you said above - doesn't work. All fixed and working now, sorry for the inconvenience!
