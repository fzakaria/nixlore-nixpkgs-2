From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nyxt: 2.2.4 -> 3.1.0
Date: Thu, 08 Jun 2023 08:40:36 +0000
Message-ID: <235095.c1582149568@nixpkgs.nixlore.dev>
In-Reply-To: <235095@nixpkgs.nixlore.dev>
References: <235095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235095#issuecomment-1582149568
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still think that if we have quicklisp mass-import, then version overrides are better with versions in the attribute names.

(I am not 100% sure what is the proper way to handle Nyxt so that «you can't load Nyxt and magicl at once _at all_» goes away, but that question is out of scope…)
