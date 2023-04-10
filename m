From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.class_group_vdf: Bump MACOSX_DEPLOYMENT_TARGET to fix build
Date: Mon, 10 Apr 2023 14:07:30 +0000
Message-ID: <225260.c1501858432@nixpkgs.nixlore.dev>
In-Reply-To: <225260@nixpkgs.nixlore.dev>
References: <225260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225260#issuecomment-1501858432
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should probably only target x86_64-darwin since aarch64-darwin already uses a newer version
