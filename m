From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome builtin screenshot tries to write a file with null filename
Date: Sun, 02 Aug 2020 09:05:50 +0000
Message-ID: <94130.c667648490@nixpkgs.nixlore.dev>
In-Reply-To: <94130@nixpkgs.nixlore.dev>
References: <94130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94130#issuecomment-667648490
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't experience the issue either, updated to latest unstable channel a day ago.

Could you tell us what's the output of: `env | grep XDG`?
