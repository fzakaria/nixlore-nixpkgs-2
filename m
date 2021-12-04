From: "dmayle" <dmayle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam fails to install on fresh build on nixos 21.05 and on nixos unstable
Date: Sat, 04 Dec 2021 03:09:31 +0000
Message-ID: <147075.c985956118@nixpkgs.nixlore.dev>
In-Reply-To: <147075@nixpkgs.nixlore.dev>
References: <147075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147075#issuecomment-985956118
X-GitHub-Login: dmayle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still trying to figure this out, and would greatly appreciate any help.  It's bash that's throwing a segfault, and I don't understand that.  I've got an strace that shows the segfault, along with the logs showing that it's bash:
https://pastebin.com/BYcwQq0D
