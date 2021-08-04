From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/boot-media: soft-force entire fs layout
Date: Wed, 04 Aug 2021 09:55:13 +0000
Message-ID: <132583.c892525737@nixpkgs.nixlore.dev>
In-Reply-To: <132583@nixpkgs.nixlore.dev>
References: <132583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132583#issuecomment-892525737
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we use mkOverride 60 for everything, don't we get the same conflicting issue as in the beginning?
