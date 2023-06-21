From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch: statically link against magma
Date: Wed, 21 Jun 2023 20:17:27 +0000
Message-ID: <238465.c1601613282@nixpkgs.nixlore.dev>
In-Reply-To: <238465@nixpkgs.nixlore.dev>
References: <238465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238465#issuecomment-1601613282
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ahh ok ok, I think I misunderstood! so the intended relationship between static and cudaSupport is at the pytorch level, not the magma level?
