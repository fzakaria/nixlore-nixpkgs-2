From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libvirtd: add package option
Date: Thu, 08 Apr 2021 21:23:10 +0000
Message-ID: <115658.c816216529@nixpkgs.nixlore.dev>
In-Reply-To: <115658@nixpkgs.nixlore.dev>
References: <115658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115658#issuecomment-816216529
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `libvirt` also appears in `environment.systemPackages` and `systemd.services.libvirt-guests` and needs to be switched out there as well, right?

Good catch. Fixed that, too.
