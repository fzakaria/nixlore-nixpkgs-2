From: "bhootd" <bhootd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ocaml-vdom: init at 0.2
Date: Mon, 22 Aug 2022 09:43:44 +0000
Message-ID: <187622.c1222111593@nixpkgs.nixlore.dev>
In-Reply-To: <187622@nixpkgs.nixlore.dev>
References: <187622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187622#issuecomment-1222111593
X-GitHub-Login: bhootd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am curious to learn how to decide what goes where. I usually base a derivation on the package's opam file. In `ocaml-vdom`'s case, it does't explicitly list `ojs`. Even its `dune` file does not list an explicit dependency on `ojs`.

How do I figure it out?
