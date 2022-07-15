From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kmod: 29 -> 30
Date: Fri, 15 Jul 2022 21:04:03 +0000
Message-ID: <181170.c1185939244@nixpkgs.nixlore.dev>
In-Reply-To: <181170@nixpkgs.nixlore.dev>
References: <181170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181170#issuecomment-1185939244
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One of my VMs fails to boot with zstd compression format errors. Might be related. Will investigate. Converting to a draft for now.

Failure was caused by unrelated changes. `staging` with `kmod-30` update alone boots a VM just fine. Flipping back to review.
