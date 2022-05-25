From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fixLibtool(): replace /usr/bin/file in ./configure, add file to common-path.nix
Date: Wed, 25 May 2022 10:08:32 +0000
Message-ID: <168413.r984558351@nixpkgs.nixlore.dev>
In-Reply-To: <168413@nixpkgs.nixlore.dev>
References: <168413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168413#pullrequestreview-984558351
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Built

* sway
* systemd
* pandoc
* emacs

On `x86_64-linux` and all seems well. Will try some cross builds now to make sure that that did not regress.

Reviewed-by: sternenseemann <sternenseemann@users.noreply.github.com>
