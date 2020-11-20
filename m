From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell builds do not always build/source test dependencies
Date: Fri, 20 Nov 2020 08:04:23 +0000
Message-ID: <104349.c731006865@nixpkgs.nixlore.dev>
In-Reply-To: <104349@nixpkgs.nixlore.dev>
References: <104349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104349#issuecomment-731006865
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with that all! Sorry for the communication mishap!

> I defaulted `doBenchmarks` to `false` so that the hash wouldn't change for anyone currently using `shellFor`

I had not considered this, makes sense!
