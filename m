From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpentTX doesn't compile due to gcc version
Date: Sat, 18 Jul 2020 19:36:33 +0000
Message-ID: <93438.c660531543@nixpkgs.nixlore.dev>
In-Reply-To: <93438@nixpkgs.nixlore.dev>
References: <93438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93438#issuecomment-660531543
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce this, and the build is [succeeding on Hydra](https://hydra.nixos.org/job/nixpkgs/trunk/opentx.x86_64-linux). Perhaps you have an overlay that might be causing this failure?
