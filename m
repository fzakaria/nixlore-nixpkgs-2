From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ioquake3: 2019-05-29 -> 2020-08-29
Date: Tue, 29 Dec 2020 04:36:26 +0000
Message-ID: <96935.c751943173@nixpkgs.nixlore.dev>
In-Reply-To: <96935@nixpkgs.nixlore.dev>
References: <96935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96935#issuecomment-751943173
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 96935` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- ioquake3
- quake3demo

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.
