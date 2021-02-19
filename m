From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [staging] perlPackages: bulk update
Date: Fri, 19 Feb 2021 17:00:43 +0000
Message-ID: <112386.c782204598@nixpkgs.nixlore.dev>
In-Reply-To: <112386@nixpkgs.nixlore.dev>
References: <112386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112386#issuecomment-782204598
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ofbork is unhappy about `stdenv.lib`, I will fix that in `cpan2nix`.
Could you do `s/stdenv.lib/lib/g` here? it is too simple an issue to make a PR for PR
