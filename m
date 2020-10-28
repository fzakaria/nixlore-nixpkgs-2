From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Post 20.09 cleanup
Date: Wed, 28 Oct 2020 15:57:13 +0000
Message-ID: <101863.c718031291@nixpkgs.nixlore.dev>
In-Reply-To: <101863@nixpkgs.nixlore.dev>
References: <101863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101863#issuecomment-718031291
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just updated a system to the latest 20.09 channel version and realized the `libtensorflow-bin` package has been marked as broken even thought it builds just fine (and is actually cached by hydra). What metric did you use to decide something should be broken? (I somehow lost track of the conversation across multiple issues & PRs).
