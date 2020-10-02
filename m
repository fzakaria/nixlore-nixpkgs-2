From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Create NixOS release criterias
Date: Fri, 02 Oct 2020 15:12:55 +0000
Message-ID: <99334.c702791500@nixpkgs.nixlore.dev>
In-Reply-To: <99334@nixpkgs.nixlore.dev>
References: <99334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99334#issuecomment-702791500
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lets move that discussion elsewhere. It seems off-topic for this issue.  I also do not see how flakes would fix closure-bloat. It's probably more likely to accidentally introduce it than to get rid of it.    Monorepos make getting rid of closure bloat easier as you have one single source of truth. One version of a package; whilst with flakes you have potentially endless sources of truth.
