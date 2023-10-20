From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A function `rebuildDependencyClosure` that produces an efficient closure for offline rebuilds
Date: Fri, 20 Oct 2023 06:21:23 +0000
Message-ID: <180529.c1772152588@nixpkgs.nixlore.dev>
In-Reply-To: <180529@nixpkgs.nixlore.dev>
References: <180529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180529#issuecomment-1772152588
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `write all the referenced outputs of those derivation to a file in $out`

Let's assume I got the `#1` working and I have a list of missing derivations, how do you get the outputs referenced by a derivation? I'm missing something.
