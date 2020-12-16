From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: Add nativeComp packaging infrastructure
Date: Wed, 16 Dec 2020 19:15:02 +0000
Message-ID: <104010.c746858391@nixpkgs.nixlore.dev>
In-Reply-To: <104010@nixpkgs.nixlore.dev>
References: <104010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104010#issuecomment-746858391
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tadfisher I've implemented the changes related to emacs#44726 and rebased this PR on @alyssais's latest correctness fixes re `EMACSLOADPATH`. I also implemented the same thing for `EMACSNATIVELOADPATH`.
