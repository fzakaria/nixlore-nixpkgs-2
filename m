From: "Zahrun" <Zahrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam fails to open
Date: Tue, 21 Mar 2023 17:31:02 +0000
Message-ID: <221698.c1478315152@nixpkgs.nixlore.dev>
In-Reply-To: <221698@nixpkgs.nixlore.dev>
References: <221698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221698#issuecomment-1478315152
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here you go https://github.com/NixOS/nixpkgs/pull/222390

Actually, I think that it would be even better to add a meta flag `relatedOptions` that we can fill per package, give all the options that relate to each package and that will pop out visibly in https://search.nixos.org/packages. What do you think?
