From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docbook to CommonMark Best Practices
Date: Wed, 19 Oct 2022 00:05:21 +0000
Message-ID: <105243.c1283158886@nixpkgs.nixlore.dev>
In-Reply-To: <105243@nixpkgs.nixlore.dev>
References: <105243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105243#issuecomment-1283158886
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No need to create links to headings, we have a script for that in the manual. Only the anchor definitions (using the syntax described in the _Preserve section anchor links_ section in the top of this issue or [in the manual](https://nixos.org/manual/nixpkgs/stable/#ssec-contributing-markup-anchors)) is necessary.
