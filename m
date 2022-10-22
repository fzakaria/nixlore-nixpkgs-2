From: "spiderbit" <spiderbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: exwm.extraPackages not availible
Date: Sat, 22 Oct 2022 23:39:53 +0000
Message-ID: <197292.c1287949244@nixpkgs.nixlore.dev>
In-Reply-To: <197292@nixpkgs.nixlore.dev>
References: <197292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197292#issuecomment-1287949244
X-GitHub-Login: spiderbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well rebooted now vterm works, but telega brings some weird:

> string-trim-right: Wrong type argument: stringp, nil

Error, strange enough if I try to run telega but also if I try to describe-function telega...

and xwwp does not work because:

> user-error: Your Emacs was not compiled with xwidgets support
