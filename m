From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sage: import sphinx and sympy update patches, update pari 2.13 patch
Date: Fri, 02 Jul 2021 07:09:43 +0000
Message-ID: <128831.c872773377@nixpkgs.nixlore.dev>
In-Reply-To: <128831@nixpkgs.nixlore.dev>
References: <128831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128831#issuecomment-872773377
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>By the way, I don't remember having this problem (rebases mid-ticket messing up the diffs) before. Maybe something changed upstream and patches are no longer being rebased before getting pushed to the `develop` branch?

Oh well, I somewhat like having an idea what to do without the assumption «everyone knows the development habits of upstream very very precisely and acts according to this knowledge»… I wonder if making upstream issue reference a mandatory but ignored string parameter is a good idea… probably not.
