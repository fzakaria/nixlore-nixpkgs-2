From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libjxl: Fix tests on darwin
Date: Mon, 03 Jan 2022 16:10:49 +0000
Message-ID: <152728.c1004196056@nixpkgs.nixlore.dev>
In-Reply-To: <152728@nixpkgs.nixlore.dev>
References: <152728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152728#issuecomment-1004196056
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

p.s. rebuilds on staging are quite taxing. Often *I* will cherry-pick the relevant commit(s) back to master for testing and deem that "good enough". In this case I would cherry-pick both the 0.6.1 bump and then your commit and test that.
