From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s_1_26: 1.26.4+k3s1 -> 1.26.5+k3s1
Date: Sat, 08 Jul 2023 12:39:48 +0000
Message-ID: <239030.c1627229696@nixpkgs.nixlore.dev>
In-Reply-To: <239030@nixpkgs.nixlore.dev>
References: <239030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239030#issuecomment-1627229696
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the package got restructured after we cut the release branch, this one will need a manual backport.
I'll pick that up.

That should then let the 1.26.6 be able to go through the above automatic backport process too, which'll make that PR easier to get merged too I think.
