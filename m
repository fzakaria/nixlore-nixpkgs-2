From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitlab: Use Git 2.35.x to avoid bug in 2.36.1
Date: Wed, 22 Jun 2022 14:41:59 +0000
Message-ID: <177776.c1163194352@nixpkgs.nixlore.dev>
In-Reply-To: <177776@nixpkgs.nixlore.dev>
References: <177776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177776#issuecomment-1163194352
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We haven't had any reports previously about issues with using upstream Git. The patches included in the gitaly repo seem to be patches slated for upstream inclusion anyway, not feature additions needed for gitaly only.
