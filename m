From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging Request: Veloren
Date: Thu, 09 Nov 2023 08:23:26 +0000
Message-ID: <95226.c1803357801@nixpkgs.nixlore.dev>
In-Reply-To: <95226@nixpkgs.nixlore.dev>
References: <95226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95226#issuecomment-1803357801
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not too keen on using a launcher that fetches random binaries from the internet.
The flake provided by upstream is also broken (it has been for a [while](https://gitlab.com/veloren/veloren/-/issues/1418)).

I would appreciate a proper package in Nixpkgs, maybe with the assets split out if that's a concern.
