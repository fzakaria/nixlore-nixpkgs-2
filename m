From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/i18n: don't build all supportedLocales by default
Date: Thu, 07 Jul 2022 09:02:42 +0000
Message-ID: <177318.c1177282023@nixpkgs.nixlore.dev>
In-Reply-To: <177318@nixpkgs.nixlore.dev>
References: <177318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177318#issuecomment-1177282023
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think unconditionally generating `C.UTF-8/UTF-8` is probably also a good idea.
