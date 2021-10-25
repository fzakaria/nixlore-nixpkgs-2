From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME 41 starts in X11 by default
Date: Mon, 25 Oct 2021 23:47:37 +0000
Message-ID: <142882.c951425410@nixpkgs.nixlore.dev>
In-Reply-To: <142882@nixpkgs.nixlore.dev>
References: <142882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142882#issuecomment-951425410
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hastebin.com/sinahaxemi.yaml
Not sure if this is enough info, but trying the `--since` only yielded logs up until today. So this is `# journalctl -xe --until tomorrow`.

**EDIT:** Not sure if there's any *bin which supports large files, but here's `journalctl -xb`
[journalctl.log](https://github.com/NixOS/nixpkgs/files/7414129/journalctl.log)
