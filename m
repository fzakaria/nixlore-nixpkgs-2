From: "royneary" <royneary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: epkowa recognizes GT-F720 USB scanner only as root
Date: Fri, 12 Jun 2020 16:40:32 +0000
Message-ID: <90184.c643375754@nixpkgs.nixlore.dev>
In-Reply-To: <90184@nixpkgs.nixlore.dev>
References: <90184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90184#issuecomment-643375754
X-GitHub-Login: royneary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to be Gnome's fault. When I login on a non-graphical shell, ``LD_LIBRARY_PATH`` is set correctly.
