From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Advanced options
Date: Tue, 26 Sep 2023 15:12:32 +0000
Message-ID: <257300.c1735747315@nixpkgs.nixlore.dev>
In-Reply-To: <257300@nixpkgs.nixlore.dev>
References: <257300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257300#issuecomment-1735747315
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the same can not be said for a module with 30 options.

Isn't that a strawman though ? In my experience most modules have a very limited number of options eg. <= 10 and because there are so few you want to see all of them since they are all important.
If you need 30 options then you are better writing the config yourself IMO or out of tree module. The "settings" format is a nice escape hatch too.
