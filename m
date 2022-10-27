From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] nixos/luksroot: Add `askForPin` option
Date: Thu, 27 Oct 2022 15:24:55 +0000
Message-ID: <149241.c1293702136@nixpkgs.nixlore.dev>
In-Reply-To: <149241@nixpkgs.nixlore.dev>
References: <149241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149241#issuecomment-1293702136
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For those who follow `nixos-unstable` and who are able to use the new systemd-based initrd, #189676 was merged recently that allows for use of FIDO2 hardware security keys for unlocking disks that works (in my experience) very reliably.
