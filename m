From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] talosctl: provide path to UEFI firmware
Date: Fri, 08 Apr 2022 08:35:14 +0000
Message-ID: <167836.c1092601616@nixpkgs.nixlore.dev>
In-Reply-To: <167836@nixpkgs.nixlore.dev>
References: <167836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167836#issuecomment-1092601616
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What alternative do you propose?

Nothing.

`qemu` isn't essential functionality, rather the opposite. These paths aren't needed for most uses of `talosctl`, why complicate it?
