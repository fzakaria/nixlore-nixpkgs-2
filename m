From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 101: file-roller-3.36.3: 1 advisory [3.9]
Date: Wed, 26 May 2021 08:23:32 +0000
Message-ID: <120373.c848572578@nixpkgs.nixlore.dev>
In-Reply-To: <120373@nixpkgs.nixlore.dev>
References: <120373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120373#issuecomment-848572578
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to be indeed fixed by 3.36.4, commit https://gitlab.gnome.org/GNOME/file-roller/-/commit/4aaa7c65140762d5cf0df335a7bb795f242d18a8

Basically, the CVE was assigned around the same time the fix was implemented and awaits reanalysis.
