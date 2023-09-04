From: "lboklin" <lboklin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS boots to tty1 instead of graphical session
Date: Mon, 04 Sep 2023 06:26:15 +0000
Message-ID: <251974.c1704683253@nixpkgs.nixlore.dev>
In-Reply-To: <251974@nixpkgs.nixlore.dev>
References: <251974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251974#issuecomment-1704683253
X-GitHub-Login: lboklin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for clarifying. Here's the output:

```console
$ loginctl
SESSION  UID USER   SEAT  TTY
      1 1002 ludvig seat0 tty2
      3 1002 ludvig seat0 tty6

2 sessions listed.
```
