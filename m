From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: github-desktop: Cannot connect github account
Date: Wed, 27 Apr 2022 21:41:23 +0000
Message-ID: <170419.c1111511017@nixpkgs.nixlore.dev>
In-Reply-To: <170419@nixpkgs.nixlore.dev>
References: <170419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170419#issuecomment-1111511017
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

probably caused by the package not having a desktop file with a `x-scheme-handler` entry or not having a desktop file at all
