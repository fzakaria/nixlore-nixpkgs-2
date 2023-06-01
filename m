From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cypthon: moduralize so it can be called with other versions
Date: Thu, 01 Jun 2023 12:28:52 +0000
Message-ID: <234797.c1571964665@nixpkgs.nixlore.dev>
In-Reply-To: <234797@nixpkgs.nixlore.dev>
References: <234797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234797#issuecomment-1571964665
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh I've used the `src` override approach, but moved the dynamicly-produced patch as an input.
