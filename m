From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub: 2.0.4 -> 2.0.6-rc1
Date: Tue, 23 Mar 2021 01:57:28 +0000
Message-ID: <115310.c804524979@nixpkgs.nixlore.dev>
In-Reply-To: <115310@nixpkgs.nixlore.dev>
References: <115310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115310#issuecomment-804524979
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Deployed to AWS.

I got this error:

Installing for i386-pc platform.
/nix/store/mr443rqlbkim37zhy0pwgzq4hnhvgf19-grub-2.06-rc1/sbin/grub-install: warning: cannot open directory `/nix/store/mr443rqlbkim37zhy0pwgzq4hnhvgf19-grub-2.06-rc1/share/locale': No such file or directory.


```
** awsserver
updating GRUB 2 menu...
1 block

Asking host to reboot ... Remote host disconnected.
OK
Waiting for host to come online .ssh: connect to host 54.146.222.60 port 22: Connection refused
.... OK
Running healthchecks on awsserver (54.146.222.60):
Health checks OK
Done: awsserver

```

:+1:
