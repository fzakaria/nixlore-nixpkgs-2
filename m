From: "mtoohey31" <mtoohey31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Regression on master: a 'i686-linux' with features {} is required to build ..., but I am a 'x86_64-linux'
Date: Wed, 01 Jun 2022 22:29:10 +0000
Message-ID: <168192.c1144206288@nixpkgs.nixlore.dev>
In-Reply-To: <168192@nixpkgs.nixlore.dev>
References: <168192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168192#issuecomment-1144206288
X-GitHub-Login: mtoohey31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ahh, that makes sense, thank you! I'll confirm that was the problem and we can close this in just a minute, after things build sucessfully.

Edit: yep, that fixed it, things are building now! Thanks again!
