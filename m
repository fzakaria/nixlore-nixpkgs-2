From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ryujinx: SDL motion input doesn't work
Date: Mon, 15 May 2023 15:09:51 +0000
Message-ID: <230927.c1548050999@nixpkgs.nixlore.dev>
In-Reply-To: <230927@nixpkgs.nixlore.dev>
References: <230927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230927#issuecomment-1548050999
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So the ryujinx that *was* working with motion controls was also on nixos ran via `steam-run`?

Yes.

Also, another thing: Dolphin also supports motion input with SDL[^1], and that one also works even when compiled from NixOS.

[^1]:  If compiled with `ENABLE_SDL`.
