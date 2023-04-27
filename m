From: "yipengsun" <yipengsun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] root: 6.26.10 -> 6.28.06
Date: Thu, 27 Apr 2023 18:37:30 +0000
Message-ID: <215187.c1526151288@nixpkgs.nixlore.dev>
In-Reply-To: <215187@nixpkgs.nixlore.dev>
References: <215187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215187#issuecomment-1526151288
X-GitHub-Login: yipengsun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a bug in ROOT 6.28.02 that prevents HistFactory from working: https://github.com/root-project/root/issues/12729

We probably should wait until that bug is fixed.
