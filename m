From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] binutils: 2.35.1 -> 2.37
Date: Fri, 30 Apr 2021 15:40:31 +0000
Message-ID: <118945.c830182923@nixpkgs.nixlore.dev>
In-Reply-To: <118945@nixpkgs.nixlore.dev>
References: <118945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118945#issuecomment-830182923
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, this state is just temporary.  The thing is that staging (sometimes) contains undiscovered regressions that are unrelated to the PR you want to test on Hydra.
