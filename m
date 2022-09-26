From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Prevent eval breakage in CUDA extensions
Date: Mon, 26 Sep 2022 04:43:08 +0000
Message-ID: <192958.c1257474125@nixpkgs.nixlore.dev>
In-Reply-To: <192958@nixpkgs.nixlore.dev>
References: <192958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192958#issuecomment-1257474125
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, well `Nothing to be built.` as far as nixpkgs-review is concerned. I'm guessing this is bc I have CAS enabled. So everything builds fine for me.

Only remaining issue is if we can get a warning when the version is not found. Does anyone know if such a thing is possible in Nix?
