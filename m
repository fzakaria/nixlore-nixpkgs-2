From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terraform-providers.gitlab: 3.18.0 -> 3.19.0
Date: Mon, 14 Nov 2022 14:40:22 +0000
Message-ID: <200642.c1313859650@nixpkgs.nixlore.dev>
In-Reply-To: <200642@nixpkgs.nixlore.dev>
References: <200642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200642#issuecomment-1313859650
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As long as gitlab can be auto-updated I'm fine with keeping it around. That was the point of removing weird packages; to 
help with the automation. nixpkgs has some advantages like the fact that it can support architectures that haven't been published to registry.terraform.io (something I encountered on M1).
