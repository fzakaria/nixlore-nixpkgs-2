From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] jetbrains: add mainPrograms
Date: Thu, 03 Jun 2021 13:59:25 +0000
Message-ID: <125498.c853891891@nixpkgs.nixlore.dev>
In-Reply-To: <125498@nixpkgs.nixlore.dev>
References: <125498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125498#issuecomment-853891891
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have no idea why ofBorg fails to find the attr, `nix eval -f . jetbrains.jdk.meta.mainProgram` works just fine on my checkout.
