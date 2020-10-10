From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] xmonad: put the correct xmonad binary in PATH
Date: Sat, 10 Oct 2020 18:01:13 +0000
Message-ID: <100141.c706588425@nixpkgs.nixlore.dev>
In-Reply-To: <100141@nixpkgs.nixlore.dev>
References: <100141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100141#issuecomment-706588425
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems like a good idea. This sadly has broken the xmonad test in nixos/tests because it depended on this "broken" behavior. Would be nice of you if you could fix it also :)
