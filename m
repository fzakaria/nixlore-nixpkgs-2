From: "ethorsoe" <ethorsoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.11] electron: add missing wayland runtimeDependency
Date: Tue, 03 Jan 2023 13:04:42 +0000
Message-ID: <208742.c1369744568@nixpkgs.nixlore.dev>
In-Reply-To: <208742@nixpkgs.nixlore.dev>
References: <208742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208742#issuecomment-1369744568
X-GitHub-Login: ethorsoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my part I can confirm having tested this with element-desktop and fixes the missing `libwayland-cursor.so.0` issue for me.
