From: "dhruvio" <dhruvio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHCJS failing to build on x86_64-linux
Date: Fri, 21 Aug 2020 23:18:38 +0000
Message-ID: <95931.c678553482@nixpkgs.nixlore.dev>
In-Reply-To: <95931@nixpkgs.nixlore.dev>
References: <95931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95931#issuecomment-678553482
X-GitHub-Login: dhruvio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this is the commit that results in this regression: https://github.com/NixOS/nixpkgs/commit/e037eb4046df34520780af723a33bee3ee15032d

cc @peti
