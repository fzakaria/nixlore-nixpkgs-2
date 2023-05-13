From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.torchaudio: 2.0.1 -> 2.0.2
Date: Sat, 13 May 2023 17:12:27 +0000
Message-ID: <231680.c1546712935@nixpkgs.nixlore.dev>
In-Reply-To: <231680@nixpkgs.nixlore.dev>
References: <231680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231680#issuecomment-1546712935
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hm, why close it?

Because #227957 is already fixing `tensorboard`. And this PR depends on that. [That should happen first.]
