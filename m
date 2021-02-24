From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Perl fails to cross-compile from macOS
Date: Wed, 24 Feb 2021 16:35:04 +0000
Message-ID: <113985.c785204480@nixpkgs.nixlore.dev>
In-Reply-To: <113985@nixpkgs.nixlore.dev>
References: <113985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113985#issuecomment-785204480
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've cleaned the patch to have no more confusions, could you try this fix here : https://gist.github.com/SCOTT-HAMILTON/7a606041b497a379191cf77ca84c95d4.

Unfortunately since perl is a dependency of many packages I have approximately 200 from-source builds to perform 😅. Perhaps @SuperSandro2000 can test on his macOS VM?
