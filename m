From: "jgonyea" <jgonyea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `waydroid first-launch` fails to launch
Date: Fri, 20 Jan 2023 14:28:56 +0000
Message-ID: <211741.c1398470132@nixpkgs.nixlore.dev>
In-Reply-To: <211741@nixpkgs.nixlore.dev>
References: <211741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211741#issuecomment-1398470132
X-GitHub-Login: jgonyea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get the following on my KDE NixOS install:
```bash
$ sudo waydroid first-launch
[09:28:20] ERROR: Namespace Gtk not available
[09:28:20] See also: <https://github.com/waydroid>
Run 'waydroid log' for details.

```
NixOS 22.11
Linux glider 5.15.88 #1-NixOS SMP Sat Jan 14 09:23:29 UTC 2023 aarch64 GNU/Linux
