From: "patmuk" <patmuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ```flutter build ios``` fails
Date: Fri, 10 May 2024 09:23:46 +0000
Message-ID: <243448.c2104266002@nixpkgs.nixlore.dev>
In-Reply-To: <243448@nixpkgs.nixlore.dev>
References: <243448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243448#issuecomment-2104266002
X-GitHub-Login: patmuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some diffs might be because of the version difference (local flutter: 3.19.5 vs nix flutter: 3.19.4).

I will downgrade my local flutter to the same version and post a new `diff -r`.
