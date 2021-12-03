From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failed to build gcc9.4 due to signal 11 (Segmentation fault)
Date: Fri, 03 Dec 2021 08:43:42 +0000
Message-ID: <148391.c985321248@nixpkgs.nixlore.dev>
In-Reply-To: <148391@nixpkgs.nixlore.dev>
References: <148391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148391#issuecomment-985321248
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not clear why you even do this; `gcc9` is the current default for aarch64-linux.
