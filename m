From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mongodb-4_2: 4.2.19 -> 4.2.24
Date: Sun, 19 Mar 2023 22:39:49 +0000
Message-ID: <222045.c1475422017@nixpkgs.nixlore.dev>
In-Reply-To: <222045@nixpkgs.nixlore.dev>
References: <222045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222045#issuecomment-1475422017
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added a small fix to let it compile for aarch64 linux under GCC 12, otherwise I can't get my unifi controller updated.
When I tackle the later mongodb versions, I'll add the same patch, didn't wanna do it here.
