From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Update packages from libimobiledevice repository
Date: Thu, 08 Jun 2023 06:28:30 +0000
Message-ID: <236033.c1581963528@nixpkgs.nixlore.dev>
In-Reply-To: <236033@nixpkgs.nixlore.dev>
References: <236033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236033#issuecomment-1581963528
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've got 243 packages built on `x86_64-linux`, with the following regressions:

- ios-webkit-debug-proxy (ios-webkit-debug-proxy.dev)
- usbmuxd2
- libgpod (libgpod.dev, gtkpod, rhythmbox, strawberry)
