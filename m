From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Inochi2D: do not publish in-repo with branding
Date: Tue, 26 Apr 2022 07:54:29 +0000
Message-ID: <170315.c1109469049@nixpkgs.nixlore.dev>
In-Reply-To: <170315@nixpkgs.nixlore.dev>
References: <170315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170315#issuecomment-1109469049
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Licenses are not the only intellectual property we have to consider in Nixpkgs.  Permission to use the logo and branding is also a trademark issue.  There's a pretty well established [precedent](https://en.wikipedia.org/wiki/Mozilla_software_rebranded_by_Debian) of free software that has to have the official branding stripped to be distributed in package repositories, and we've done it in Nixpkgs before.  It does not make the software non-free — it's even explicitly allowed by e.g. the GPL (§7e).

I don't think there's more action required to be taken here, since the software is indeed not currently packaged, but it's important to understand that it's more complicated than it simply being up to the packager whether they comply with the request or not.
