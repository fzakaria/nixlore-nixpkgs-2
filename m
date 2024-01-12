From: "emilioziniades" <emilioziniades@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: cooklang-chef
Date: Fri, 12 Jan 2024 22:33:50 +0000
Message-ID: <260025.c1890068626@nixpkgs.nixlore.dev>
In-Reply-To: <260025@nixpkgs.nixlore.dev>
References: <260025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260025#issuecomment-1890068626
X-GitHub-Login: emilioziniades
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> ✨ consider it blessed ✨

Thanks!

> I had the same initial impression. When I started digging in I saw that the two are fairly closely related and actually have some interdependency. IIRC the official cookcli depends on a crate inside chef for converting to markdown. While one is official, chef is very popular and its maintainer is very active in the whole ecosystem. I won't be surprised if eventually there is desire to have both packages.

Ah, interesting. I wasn't aware of that additional context. There's no reason that both can't be included in nixpkgs. I will reopen this issue incase someone else wants to grab it.
