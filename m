From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: Fix _CS_PATH to include default profile
Date: Tue, 04 Jan 2022 11:56:40 +0000
Message-ID: <94937.c1004746921@nixpkgs.nixlore.dev>
In-Reply-To: <94937@nixpkgs.nixlore.dev>
References: <94937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94937#issuecomment-1004746921
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> /bin and /usr/bin are unused in NixOS.

but not when nixpkgs is used in another Distro. I think it is save to add the new entry but not to remove the default entries.

> Yet again, _not_ stale.

It didn't get any attention in the last 6 months which is stale. That does not mean it is irrelevant.
