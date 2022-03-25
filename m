From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: 2.1.3 -> 2.1.4
Date: Fri, 25 Mar 2022 01:27:00 +0000
Message-ID: <165698.c1078564814@nixpkgs.nixlore.dev>
In-Reply-To: <165698@nixpkgs.nixlore.dev>
References: <165698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165698#issuecomment-1078564814
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be fast-tracked and backported quickly, because 2.1.4 fixes a catastrophic bug introduced in 2.1.3 affecting Linux 5.16.

- https://github.com/openzfs/zfs/issues/13210
