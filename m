From: "zarkone" <zarkone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to manually replicate/reproduce/obtain the sha256 hash specified in Nix with fetchgit or fetchFromGitHub?
Date: Mon, 31 Aug 2020 08:29:45 +0000
Message-ID: <191128.c1246030442@nixpkgs.nixlore.dev>
In-Reply-To: <191128@nixpkgs.nixlore.dev>
References: <191128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191128#issuecomment-1246030442
X-GitHub-Login: zarkone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

good point. For me it would be fine if it would not check the length at all, but I'm afraid it could be harmful to some another parts of system I'm not aware of.
