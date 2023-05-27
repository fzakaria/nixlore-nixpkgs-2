From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] etcd: use etcd_3_5, etcd_3_3: mark vulnerable to CVE-2023-32082
Date: Sat, 27 May 2023 09:49:21 +0000
Message-ID: <233678.c1565309858@nixpkgs.nixlore.dev>
In-Reply-To: <233678@nixpkgs.nixlore.dev>
References: <233678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233678#issuecomment-1565309858
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PR has been rebased and the `etcd-cluster` fixed. `nixosTests.kubernetes` also succeeds.
