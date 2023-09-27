From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] glibc: 2.37-39 -> 2.38-23
Date: Wed, 27 Sep 2023 12:01:06 +0000
Message-ID: <247401.c1737255384@nixpkgs.nixlore.dev>
In-Reply-To: <247401@nixpkgs.nixlore.dev>
References: <247401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247401#issuecomment-1737255384
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah good to know, was about to test the base of staging because I was surprised that my last push caused the regression %) 
In this case it was necessary to avoid the merge-conflict with the glibc 2.37 bump unfortunately.

Anyways, the jobset eval keeps looking good. Do you want me to take a look at another regression we should fix before this lands ins taging?
