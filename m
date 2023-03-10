From: "ThibaultLemaire" <ThibaultLemaire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bctoolbox: 5.2.16 -> 5.2.30
Date: Fri, 10 Mar 2023 09:37:54 +0000
Message-ID: <220424.r1334464994@nixpkgs.nixlore.dev>
In-Reply-To: <220424@nixpkgs.nixlore.dev>
References: <220424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220424#pullrequestreview-1334464994
X-GitHub-Login: ThibaultLemaire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Following the same procedure as [my comment on your bc-decaf PR](https://github.com/NixOS/nixpkgs/pull/220420#pullrequestreview-1334451748), this version is misaligned. Version 5.2.16 is the one shipped officially with Linphone Desktop 5.0.8.

Chances are 5.2.30 will work as well, but that is not guaranteed. Do you need that specific version for an other package?

If not, I suggest to leave bctoolbox as it is until Linphone Desktop is upgraded.
