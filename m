From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update gnome extensions and remove manuall packaging for dash-to-dock
Date: Mon, 18 Oct 2021 07:40:06 +0000
Message-ID: <142037.c945450896@nixpkgs.nixlore.dev>
In-Reply-To: <142037@nixpkgs.nixlore.dev>
References: <142037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142037#issuecomment-945450896
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar Yes, we should add them. We should also bump `gnomeExtensions` to point to 41 extensions instead. But this may happen in a separate PR, this is fine as is.

@rhoriguchi Looks good so far. Please add an override to keep the maintainers of the extension the same (feel free to add yourself).
