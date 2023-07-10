From: "kampka" <kampka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pulumiPackages.pulumi-language-{go,nodejs}: fix build
Date: Mon, 10 Jul 2023 09:23:05 +0000
Message-ID: <239917.c1628573256@nixpkgs.nixlore.dev>
In-Reply-To: <239917@nixpkgs.nixlore.dev>
References: <239917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239917#issuecomment-1628573256
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Technically, this compiles again, but I don't think the provides get installed correctly when trying to use it.
@wegank did you try it out and can provide some pointers ?
