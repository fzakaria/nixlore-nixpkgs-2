From: "sei40kr" <sei40kr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-shell-pomodoro: 0.20.0 -> 0.21.0
Date: Sun, 17 Apr 2022 16:27:19 +0000
Message-ID: <169011.c1100910763@nixpkgs.nixlore.dev>
In-Reply-To: <169011@nixpkgs.nixlore.dev>
References: <169011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169011#issuecomment-1100910763
X-GitHub-Login: sei40kr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It breaks when entering short/long break ~IBus enabled~.

~This seems an upstream issue. (I don't know the cause is Pomodoro or IBus)~

It had nothing to do with IBus, it's Pomodoro's issue: gnome-pomodoro/gnome-pomodoro/issues/619
