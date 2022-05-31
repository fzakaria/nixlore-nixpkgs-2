From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] file: add alias libmagic
Date: Tue, 31 May 2022 15:06:33 +0000
Message-ID: <175610.c1142257647@nixpkgs.nixlore.dev>
In-Reply-To: <175610@nixpkgs.nixlore.dev>
References: <175610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175610#issuecomment-1142257647
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

why? to make libmagic easier to find.
currently i need `grep -r libmagic nixpkgs/` or `nix-locate libmagic`

why not? since when are aliases evil?
(yeah i know aliases are disabled in some nix eval's, thats why i added the trace)
