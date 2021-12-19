From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libvirt fails when redirecting a usb device to the vm
Date: Sun, 19 Dec 2021 22:19:34 +0000
Message-ID: <106594.c997471894@nixpkgs.nixlore.dev>
In-Reply-To: <106594@nixpkgs.nixlore.dev>
References: <106594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106594#issuecomment-997471894
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FFR: setting [`virtualisation.spiceUSBRedirection.enable`](https://search.nixos.org/options?channel=21.11&show=virtualisation.spiceUSBRedirection.enable&from=0&size=50&sort=relevance&type=packages&query=virtualisation.spiceUSBRedirection) to `true` should fix this
