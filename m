From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] root: enable davix and ssl support
Date: Wed, 09 Nov 2022 19:27:28 +0000
Message-ID: <200096.c1309253644@nixpkgs.nixlore.dev>
In-Reply-To: <200096@nixpkgs.nixlore.dev>
References: <200096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200096#issuecomment-1309253644
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would be nice to get xrd also working in ROOT.

Need to fix the `xrootd` package first (#169677). There might be some hidden FHS assumptions, or something I don't understand.
