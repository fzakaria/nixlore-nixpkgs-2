From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] stdenv.mkDerivation: overlay style overridable recursive attributes
Date: Wed, 06 Apr 2022 12:48:26 +0000
Message-ID: <119942.c1090229695@nixpkgs.nixlore.dev>
In-Reply-To: <119942@nixpkgs.nixlore.dev>
References: <119942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119942#issuecomment-1090229695
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra, considering that the complexity of overriding in nixpkgs comes from the number of mechanisms, would you support this addition that has the potential to decrease the number of mechanisms required?

I know you consider this to be a language level issue, but until we have a new language, we have a community of real users who seem to be overwhelmingly in favor of this capability, judging from the reaction numbers.
