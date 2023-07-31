From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.scipy: Set HOME to a writeable directory
Date: Mon, 31 Jul 2023 06:21:57 +0000
Message-ID: <246152.c1657739185@nixpkgs.nixlore.dev>
In-Reply-To: <246152@nixpkgs.nixlore.dev>
References: <246152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246152#issuecomment-1657739185
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The second commit does not suffice to fix the build for me.  Either way, we need fixes for scipy on `staging-next` branch already.  EDIT: it's also easier to test based on there, as binaries are available.
