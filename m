From: "DianaOlympos" <DianaOlympos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing erlang native interface
Date: Wed, 04 Aug 2021 12:52:06 +0000
Message-ID: <132572.c892631419@nixpkgs.nixlore.dev>
In-Reply-To: <132572@nixpkgs.nixlore.dev>
References: <132572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132572#issuecomment-892631419
X-GitHub-Login: DianaOlympos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh goddess not erl_interface. I can have a look later too, it is a bit complex because it is a header that we need to provide for the dependencies to build. So may need to think a bit on how we could do it.
