From: "squarepear" <squarepear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg-full: enable libdrm
Date: Sat, 24 Jul 2021 13:33:16 +0000
Message-ID: <131260.c886054342@nixpkgs.nixlore.dev>
In-Reply-To: <131260@nixpkgs.nixlore.dev>
References: <131260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131260#issuecomment-886054342
X-GitHub-Login: squarepear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the single build failure, it doesn't seem like it was caused by my change. Please let me know if I'm wrong about that though.
```
ERROR: Could not find a version that satisfies the requirement gym==0.12.5 (from rl-coach)
ERROR: No matching distribution found for gym==0.12.5
```
