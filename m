From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lexicon: 3.9.4 -> 3.11.2
Date: Sat, 04 Jun 2022 20:16:12 +0000
Message-ID: <175939.c1146679323@nixpkgs.nixlore.dev>
In-Reply-To: <175939@nixpkgs.nixlore.dev>
References: <175939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175939#issuecomment-1146679323
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There doesn't seem to be a good way to fix lexicon besides sticking to their poetry file.

Actually, it's rather easy to fix using our conventional `pythonPackages`: https://github.com/NixOS/nixpkgs/pull/176287
