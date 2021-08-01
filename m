From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin: gtk3-x11 is built without X11 support
Date: Sun, 01 Aug 2021 06:19:03 +0000
Message-ID: <132259.c890460539@nixpkgs.nixlore.dev>
In-Reply-To: <132259@nixpkgs.nixlore.dev>
References: <132259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132259#issuecomment-890460539
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But the meson.build file of GTK3 disables X11 support on darwin, and it is harcoded:

In that case I'd probably take the discussion upstream.
