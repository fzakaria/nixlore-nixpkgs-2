From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-runner: Fix execute() flakiness
Date: Tue, 26 Oct 2021 21:24:00 +0000
Message-ID: <142747.c952338419@nixpkgs.nixlore.dev>
In-Reply-To: <142747@nixpkgs.nixlore.dev>
References: <142747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142747#issuecomment-952338419
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had to add a flag to `execute()` for the reasons outlined in the documentation
