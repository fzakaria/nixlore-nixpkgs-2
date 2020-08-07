From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python2Packages.cryptography*: pin at 2.9.2
Date: Fri, 07 Aug 2020 09:10:10 +0000
Message-ID: <94852.c670417328@nixpkgs.nixlore.dev>
In-Reply-To: <94852@nixpkgs.nixlore.dev>
References: <94852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94852#issuecomment-670417328
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am a bit confused with their error message. They say its no longer supported, yet it does function, not? So do they mean you need to use 2.x for Python 2?
- https://github.com/pyca/cryptography/issues/5359
- https://github.com/pyca/cryptography/issues/5335 The warning causing pytest to fail is really annoying and I already noticed it somewhere.
