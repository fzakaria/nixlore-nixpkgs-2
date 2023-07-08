From: "aiotter" <aiotter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Refactor zig
Date: Sat, 08 Jul 2023 00:07:35 +0000
Message-ID: <242153.c1626376709@nixpkgs.nixlore.dev>
In-Reply-To: <242153@nixpkgs.nixlore.dev>
References: <242153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242153#issuecomment-1626376709
X-GitHub-Login: aiotter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~This seems to be a refactor largely based on your own opinion.~~

~~It is better to stick on the standard way on nixpkgs. For example, `mkDerivation` is often passed a `rec {}` set to refer to a version string on other derivations in nixpkgs. We should follow them.~~
