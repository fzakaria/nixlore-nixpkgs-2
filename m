From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cherrytree: 0.39.4 -> 0.99.37
Date: Mon, 21 Jun 2021 19:04:41 +0000
Message-ID: <126490.c865273889@nixpkgs.nixlore.dev>
In-Reply-To: <126490@nixpkgs.nixlore.dev>
References: <126490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126490#issuecomment-865273889
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gonna backport this since the version on stable is a year old, the changes to gspell and gtksourceviewmm mean that there won't be a regression in support for Darwin users and the big difference in version seems to be due to the port to a different language and not incompatibilities.
