From: "matousss" <matousss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Google Chrome is super buggy/broken after a recent upgrade
Date: Wed, 19 Jul 2023 07:48:34 +0000
Message-ID: <242113.c1641591634@nixpkgs.nixlore.dev>
In-Reply-To: <242113@nixpkgs.nixlore.dev>
References: <242113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242113#issuecomment-1641591634
X-GitHub-Login: matousss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### For people for whom the solution above does not work
I had exactly the same problem but removing cache **did not** solve the issue :(. Today I discovered that **disabling hardware acceleration** fixes the UI for me.

Hope this will help someone.
