From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reckon: 0.6.0 -> 0.7.1
Date: Sun, 07 Feb 2021 13:19:44 +0000
Message-ID: <112292.c774673353@nixpkgs.nixlore.dev>
In-Reply-To: <112292@nixpkgs.nixlore.dev>
References: <112292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112292#issuecomment-774673353
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>       `installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Fair enough, updated (though that was already there before this PR :) )
