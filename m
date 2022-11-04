From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/50] updateGolangSysHook: init
Date: Fri, 04 Nov 2022 16:14:42 +0000
Message-ID: <199243.c1303823562@nixpkgs.nixlore.dev>
In-Reply-To: <199243@nixpkgs.nixlore.dev>
References: <199243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199243#issuecomment-1303823562
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I must say I like the idea of this hook but it modifies the vendor hash FOD which is already a big problem and sometimes silently out of date for months without anyone noticing it.
