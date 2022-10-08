From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_=F0=9F=A6=9D_NixOS_22.11_-_Feature_Freeze_&_Release_Blocker?= =?utf-8?q?s?=
Date: Sat, 08 Oct 2022 22:24:48 +0000
Message-ID: <194208.c1272406697@nixpkgs.nixlore.dev>
In-Reply-To: <194208@nixpkgs.nixlore.dev>
References: <194208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/194208#issuecomment-1272406697
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For GNOME, we want to merge the 43 upgrade https://github.com/NixOS/nixpkgs/pull/182618, which is ready on the GNOME side but may bring a lot of breakage to other package sets (as can be seen on Pantheon).

But we will also want to get in fixes from 43.1, which is [due on Oct 22](https://wiki.gnome.org/FortyThree).
