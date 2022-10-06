From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] akkoma: init at 3.5.0
Date: Thu, 06 Oct 2022 14:44:12 +0000
Message-ID: <192285.c1270186929@nixpkgs.nixlore.dev>
In-Reply-To: <192285@nixpkgs.nixlore.dev>
References: <192285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192285#issuecomment-1270186929
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This makes me want to try deploying it, once it is merged. One small thing -- maybe it is a good idea to write a small piece for the [NixOS Manual's Configuration section](https://nixos.org/manual/nixos/unstable/index.html#ch-configuration)? Pleroma is in there, and it might be worth it to also mention Akkoma as a fork of Pleroma and a viable alternative.
> 
> I’ll consider it. Although the configuration option descriptions provide all the information required to set up the service itself, the database preparation and integration with a HTTP proxy might be interesting.

I added a configuration guide.

@vikanezrimaya, would you mind reviewing it?
