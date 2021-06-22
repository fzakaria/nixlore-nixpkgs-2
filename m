From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.05] gnomeExtensions: normalize pnames
Date: Tue, 22 Jun 2021 11:57:32 +0000
Message-ID: <127499.c865920339@nixpkgs.nixlore.dev>
In-Reply-To: <127499@nixpkgs.nixlore.dev>
References: <127499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127499#issuecomment-865920339
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see any problems with 6613a30c5e3ee59753181512b4bedd4121569925 on https://hydra.nixos.org/jobset/nixos/release-21.05/evals. In fact it has +14 new succeeding builds. And on https://status.nixos.org/ it seems 6613a30c5e3ee59753181512b4bedd4121569925 is the last _succeeding_ build.

I'm currently looking at https://github.com/NixOS/nixpkgs/commit/571d540abf447f97b9b4db4a1e0665ec0a4dc06f to see how to reproduce the issue.
