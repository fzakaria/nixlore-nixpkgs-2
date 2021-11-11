From: "sbourdeauducq" <sbourdeauducq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Kernels 2021-11-06
Date: Thu, 11 Nov 2021 04:09:02 +0000
Message-ID: <144921.c965970681@nixpkgs.nixlore.dev>
In-Reply-To: <144921@nixpkgs.nixlore.dev>
References: <144921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144921#issuecomment-965970681
X-GitHub-Login: sbourdeauducq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

``amdgpu`` is also affected and makes machines with AMD GPUs completely unusable. Backport of kernel 5.10.78 to 21.05 is definitely needed.
