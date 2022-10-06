From: "BenediktSeidl" <BenediktSeidl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio: 28.0.3 (additional to 27.x)
Date: Thu, 06 Oct 2022 18:59:07 +0000
Message-ID: <194578.c1270550052@nixpkgs.nixlore.dev>
In-Reply-To: <194578@nixpkgs.nixlore.dev>
References: <194578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194578#issuecomment-1270550052
X-GitHub-Login: BenediktSeidl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i also wanted to share my latest success: i got obs working with an external plugin: https://github.com/BenediktSeidl/nixpkgs/commit/b4c7471f3825e27e9960298e6a5ced0b5de80f2e but the non wrapped version of obs will exit with an error, you described above. also `obs-backgroundremoval` can only be compiled from master.
