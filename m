From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-boxes fails to install Fedora Silverblue VM
Date: Thu, 17 Nov 2022 02:43:59 +0000
Message-ID: <201555.c1317981066@nixpkgs.nixlore.dev>
In-Reply-To: <201555@nixpkgs.nixlore.dev>
References: <201555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201555#issuecomment-1317981066
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like there is `share/gnome-boxes/unattended/disk.img` in `gnome-boxes` so that might indeed be the issue.
