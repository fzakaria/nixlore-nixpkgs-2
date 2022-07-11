From: "anakryiko" <anakryiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages: unbreak new kernels on 32-bit platforms
Date: Mon, 11 Jul 2022 21:39:57 +0000
Message-ID: <178256.c1180896965@nixpkgs.nixlore.dev>
In-Reply-To: <178256@nixpkgs.nixlore.dev>
References: <178256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178256#issuecomment-1180896965
X-GitHub-Login: anakryiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the issue was in underlying libelf version, is that right? cc @acmel, seems like the issue was resolved
