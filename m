From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia driver build failure on 21.05
Date: Fri, 06 Aug 2021 08:54:53 +0000
Message-ID: <132840.c894112263@nixpkgs.nixlore.dev>
In-Reply-To: <132840@nixpkgs.nixlore.dev>
References: <132840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132840#issuecomment-894112263
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You just can't live on `linuxPackages_latest` with the unfree nvidia drivers.  They don't update fast enough.
