From: "DIzFer" <DIzFer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: builder for fontconfig-conf fails on unstable
Date: Mon, 17 Aug 2020 14:21:32 +0000
Message-ID: <95685.c674911162@nixpkgs.nixlore.dev>
In-Reply-To: <95685@nixpkgs.nixlore.dev>
References: <95685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95685#issuecomment-674911162
X-GitHub-Login: DIzFer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To save someone the bisect, the culprit seems to be f527651a675deb387fcdaac8f1cdfba216869fe0
