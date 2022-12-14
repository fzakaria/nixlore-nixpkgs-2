From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27: mark as vulnerable/insecure
Date: Wed, 14 Dec 2022 20:32:54 +0000
Message-ID: <201859.c1352123714@nixpkgs.nixlore.dev>
In-Reply-To: <201859@nixpkgs.nixlore.dev>
References: <201859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201859#issuecomment-1352123714
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Isn't Python 2.7.18.5 affected by CVE-2022-37454 and CVE-2022-45061? See https://pythoninsider.blogspot.com/2022/12/python-3111-3109-3916-3816-3716-and.html.
I filed a PR: https://github.com/NixOS/nixpkgs/pull/206130
