From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wstunnel: fix build
Date: Tue, 12 Apr 2022 22:46:06 +0000
Message-ID: <167973.c1097305498@nixpkgs.nixlore.dev>
In-Reply-To: <167973@nixpkgs.nixlore.dev>
References: <167973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167973#issuecomment-1097305498
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New test failure after staging-next, seemingly only for x86_64-linux: https://hydra.nixos.org/build/173505655

Can you investigate whether it's “just” flaky or a problem?
