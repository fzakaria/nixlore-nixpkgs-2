From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lowdown: 0.10.0 -> 0.11.1
Date: Sat, 05 Mar 2022 09:05:10 +0000
Message-ID: <162058.c1059725833@nixpkgs.nixlore.dev>
In-Reply-To: <162058@nixpkgs.nixlore.dev>
References: <162058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162058#issuecomment-1059725833
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Both failures do look unrelated, can you check if they occur without the lowdown upgrade?

Oh, right you are! Tested locally. Both `nix-doc` `nix-plugins` already fail on master. Updated the posts above accordingly.
