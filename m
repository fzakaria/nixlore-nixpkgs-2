From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use makeScope for building Erlang packages
Date: Wed, 09 Dec 2020 07:15:58 +0000
Message-ID: <106260.c741583854@nixpkgs.nixlore.dev>
In-Reply-To: <106260@nixpkgs.nixlore.dev>
References: <106260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106260#issuecomment-741583854
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If cross-compilation matters, then the recently introduced `makeScopeWithSplicing` should be used.
