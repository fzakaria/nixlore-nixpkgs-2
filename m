From: "psydvl" <psydvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_lqx, linux_zen: avoid unnecessary prefetch
Date: Wed, 06 Jul 2022 08:20:44 +0000
Message-ID: <180316.c1175929105@nixpkgs.nixlore.dev>
In-Reply-To: <180316@nixpkgs.nixlore.dev>
References: <180316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180316#issuecomment-1175929105
X-GitHub-Login: psydvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Suffix should be checked too
For example, 
https://github.com/zen-kernel/zen-kernel/releases/tag/v5.17.5-lqx1 and
https://github.com/zen-kernel/zen-kernel/releases/tag/v5.17.5-lqx2 are different versions
