From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_xorg.xorgserver:_1.20.14_=E2=86=92_21.1.7?=
Date: Thu, 09 Feb 2023 14:10:07 +0000
Message-ID: <206805.c1424249957@nixpkgs.nixlore.dev>
In-Reply-To: <206805@nixpkgs.nixlore.dev>
References: <206805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206805#issuecomment-1424249957
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @andresilva Affected by what exactly? The update to Xorg itself would affect all desktop users. The 500-1000 packages you see are pretty much all desktop packages.

I should have been more explicit in my wording. I meant affected by the issue that's preventing us from going forward with this update (see https://github.com/NixOS/nixpkgs/issues/170856 https://github.com/NixOS/nixpkgs/issues/206663). The reason I'm raising this is because I'm not seeing any progress upstream on this matter, and in the meantime we need to keep using an outdated version and backporting important fixes.
