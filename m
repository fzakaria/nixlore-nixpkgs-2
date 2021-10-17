From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfsprogs: 5.11.0 -> 5.13.0
Date: Sun, 17 Oct 2021 18:48:36 +0000
Message-ID: <141943.c945175102@nixpkgs.nixlore.dev>
In-Reply-To: <141943@nixpkgs.nixlore.dev>
References: <141943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141943#issuecomment-945175102
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch this is removing only exists in staging, so if this bump went to master it would have to be removed manually.

Ran nixos tests `installer` and `ceph-single-node`
