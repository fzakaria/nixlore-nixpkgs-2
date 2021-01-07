From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: build with multipath tcp support
Date: Thu, 07 Jan 2021 02:04:28 +0000
Message-ID: <108627.c755835387@nixpkgs.nixlore.dev>
In-Reply-To: <108627@nixpkgs.nixlore.dev>
References: <108627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108627#issuecomment-755835387
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why should this go to staging? I assume most rebuilds are kernel modules.

I just take the magic 500+ as a reason to bring it through staging just in case to not waste build time and clock up the build pipeline.
