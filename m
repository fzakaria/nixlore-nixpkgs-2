From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains.idea: add m2_home and m2 variable
Date: Tue, 02 Nov 2021 18:01:04 +0000
Message-ID: <141142.r795754439@nixpkgs.nixlore.dev>
In-Reply-To: <141142@nixpkgs.nixlore.dev>
References: <141142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141142#pullrequestreview-795754439
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if this is applicable to all jetbrains products, then we should probably add this to `jetbrains/common.nix`, as there's already a makeWrapper invocation there
