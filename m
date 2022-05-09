From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] espon-201401w, pridecat: removal
Date: Mon, 09 May 2022 06:44:18 +0000
Message-ID: <170422.c1120703803@nixpkgs.nixlore.dev>
In-Reply-To: <170422@nixpkgs.nixlore.dev>
References: <170422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170422#issuecomment-1120703803
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The packages don't have to be removed only because the maintainer is gone. In best case a new maintainer adopts them or they stay without maintainer.

The driver could still be useful as there are similar others. `pridecat` could be considered abandoned since there where no updates since 2020, but it might still work well.

In any case, to remove packages, you also have to add them to aliases. https://nixos.org/manual/nixpkgs/stable/#submitting-changes-deprecating-packages

Thanks for the clean up!
