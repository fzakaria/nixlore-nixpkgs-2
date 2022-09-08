From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] zrythm: 1.0.0-alpha.28.1.3 -> 1.0.0-beta.3.4.1
Date: Thu, 08 Sep 2022 00:12:12 +0000
Message-ID: <190218.c1240041550@nixpkgs.nixlore.dev>
In-Reply-To: <190218@nixpkgs.nixlore.dev>
References: <190218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190218#issuecomment-1240041550
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar @magnetophon this PR shouldn't have the disadvantages of the previous ones, it makes the dependency on bleeding-edge gnome clear, and should also be "standalone" usable in Nix flakes as separate input.
