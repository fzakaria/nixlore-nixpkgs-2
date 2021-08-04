From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xscreensaver warning
Date: Wed, 04 Aug 2021 14:15:00 +0000
Message-ID: <130218.c892695871@nixpkgs.nixlore.dev>
In-Reply-To: <130218@nixpkgs.nixlore.dev>
References: <130218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130218#issuecomment-892695871
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is defined in `driver/Makefile.in`, in multiple copy-pasted places (as a single directory, and the directory is also used for other things is passed). Not sure which way of patching is easier.
