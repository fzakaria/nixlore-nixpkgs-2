From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_git.compiler-rt: disable iPhone simulator
Date: Wed, 05 Apr 2023 15:39:24 +0000
Message-ID: <223256.c1497700313@nixpkgs.nixlore.dev>
In-Reply-To: <223256@nixpkgs.nixlore.dev>
References: <223256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223256#issuecomment-1497700313
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's do something simpler:

@ofborg build llvmPackages_git.compiler-rt
