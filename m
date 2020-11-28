From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixpkgs manual in CommonMark using sphinx+myst and jupyter-book
Date: Sat, 28 Nov 2020 09:56:55 +0000
Message-ID: <105036.c735208908@nixpkgs.nixlore.dev>
In-Reply-To: <105036@nixpkgs.nixlore.dev>
References: <105036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105036#issuecomment-735208908
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pandoc-style anchors are not supported, so you will `{#anchor}` appended to the heading . MyST has a different format, as well as the possibility to generate anchors.
