From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs with nativecomp fails to build
Date: Fri, 10 Dec 2021 18:58:43 +0000
Message-ID: <150085.c991218478@nixpkgs.nixlore.dev>
In-Reply-To: <150085@nixpkgs.nixlore.dev>
References: <150085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150085#issuecomment-991218478
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the log it seems that you're building Emacs 27 while native compilation was only added in Emacs 28.
