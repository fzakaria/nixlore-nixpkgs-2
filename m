From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] etcd: use etcd_3_5, etcd_3_3: mark vulnerable to CVE-2023-32082
Date: Wed, 24 May 2023 03:57:00 +0000
Message-ID: <233678.c1560423925@nixpkgs.nixlore.dev>
In-Reply-To: <233678@nixpkgs.nixlore.dev>
References: <233678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233678#issuecomment-1560423925
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`etcd-cluster` test is fixed in https://github.com/NixOS/nixpkgs/pull/233726 but it still doesn't work with the 3.5 changes in this PR.
