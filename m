From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lapce: 0.1.2 -> 0.2.0
Date: Tue, 13 Sep 2022 23:40:52 +0000
Message-ID: <189571.c1246058719@nixpkgs.nixlore.dev>
In-Reply-To: <189571@nixpkgs.nixlore.dev>
References: <189571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189571#issuecomment-1246058719
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that you're probably going to run into problems building 0.2.0 because of lapce/lapce#813. It *is* fixed in master, but that might be tricky to backport.
