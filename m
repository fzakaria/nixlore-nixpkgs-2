From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amap: init at 5.4
Date: Mon, 02 Oct 2023 00:18:39 +0000
Message-ID: <258436.r1651985134@nixpkgs.nixlore.dev>
In-Reply-To: <258436@nixpkgs.nixlore.dev>
References: <258436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258436#pullrequestreview-1651985134
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Is there a reason to use `amap`? Upstream recommends to use `nmap` instead.

Other distributions like Gentoo have [removed](https://repology.org/project/amap-pentesting/history) amap from their repositories.
