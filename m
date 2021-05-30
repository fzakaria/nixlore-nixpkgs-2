From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Fixing Libiio build
Date: Sun, 30 May 2021 23:39:12 +0000
Message-ID: <124951.c851079766@nixpkgs.nixlore.dev>
In-Reply-To: <124951@nixpkgs.nixlore.dev>
References: <124951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124951#issuecomment-851079766
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for the fix! Can you please base it against `staging`?

~~Since libiio is broken on master (https://hydra.nixos.org/eval/1674190?filter=libiio&compare=1674155&full=), this can go to staging-next.~~

Never mind, this is 10.rebuild-darwin: 0 10.rebuild-linux: 1-10
