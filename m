From: "cdstealer" <cdstealer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libvirt: openGL does not work with Nvidia GPUs
Date: Mon, 13 Jun 2022 20:56:41 +0000
Message-ID: <164436.c1154431330@nixpkgs.nixlore.dev>
In-Reply-To: <164436@nixpkgs.nixlore.dev>
References: <164436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164436#issuecomment-1154431330
X-GitHub-Login: cdstealer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I had the same issue with Gentoo.  I solved this by downgrading the proprietary driver from version 510 to 470.  I have a 1660Ti.

Hope this helps.
CD
