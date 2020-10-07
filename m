From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] expo-cli: init + implement overrideNodeAttrs
Date: Wed, 07 Oct 2020 19:34:51 +0000
Message-ID: <96509.c705149904@nixpkgs.nixlore.dev>
In-Reply-To: <96509@nixpkgs.nixlore.dev>
References: <96509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96509#issuecomment-705149904
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I will use the local internal function for now, rather than switching to a public API that would be deprecated after RFC 67. I will port to that once it gets accepted.
