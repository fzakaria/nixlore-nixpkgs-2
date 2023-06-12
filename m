From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] composable_kernel: revert split output workaround
Date: Mon, 12 Jun 2023 13:13:17 +0000
Message-ID: <236183.c1587321046@nixpkgs.nixlore.dev>
In-Reply-To: <236183@nixpkgs.nixlore.dev>
References: <236183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236183#issuecomment-1587321046
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The previous `composable_kernel` commit from #236109 appears to build on hydra, and this just gets rid of the now pointless split outputs, so it should be alright.
LGTM
