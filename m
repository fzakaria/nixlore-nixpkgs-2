From: "peterwilli" <peterwilli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cryptomator: 1.5.15 -> 1.6.7
Date: Mon, 21 Mar 2022 09:58:59 +0000
Message-ID: <160628.c1073703361@nixpkgs.nixlore.dev>
In-Reply-To: <160628@nixpkgs.nixlore.dev>
References: <160628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160628#issuecomment-1073703361
X-GitHub-Login: peterwilli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @peterwilli I got the error with OpenJFX 15. That's why I submitted the update to OpenJFX 17. Could it be that you are using a Java version from before [OpenJFX 17](https://github.com/NixOS/nixpkgs/pull/155746) was merged?

Oh! Yeah. Most likely, I dropped this in my own NixPkgs fork! I can't believe that it even built without showing an error about not having OpenJFX 17! Thanks!
