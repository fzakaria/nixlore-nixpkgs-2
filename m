From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opam-installer: init at 2.0.7
Date: Mon, 25 Jan 2021 17:15:33 +0000
Message-ID: <106346.c766970549@nixpkgs.nixlore.dev>
In-Reply-To: <106346@nixpkgs.nixlore.dev>
References: <106346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106346#issuecomment-766970549
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> BTW, it won’t build unless `useDune2` is set.

Thanks for the hint, forgot to test this PR against the updated `opam-file-format`. Should be working now.
