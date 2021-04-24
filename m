From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: update OpenRA
Date: Sat, 24 Apr 2021 11:11:02 +0000
Message-ID: <96600.c826076604@nixpkgs.nixlore.dev>
In-Reply-To: <96600@nixpkgs.nixlore.dev>
References: <96600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96600#issuecomment-826076604
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, I made another attempt, had to put in a bunch of NuGet stuff to get dependencies resolved, but now it seems that the NuGet available in nixpkgs is too old. And I don't know what other issues are still lurking behind that.
If anyone wants to pick this up, feel free to look at https://github.com/SFrijters/nixpkgs/tree/openra .
