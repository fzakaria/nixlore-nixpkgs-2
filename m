From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: fix build times
Date: Mon, 06 Sep 2021 03:10:14 +0000
Message-ID: <136696.c913304770@nixpkgs.nixlore.dev>
In-Reply-To: <136696@nixpkgs.nixlore.dev>
References: <136696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136696#issuecomment-913304770
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andersk What do you think about removing the intermediate string variable `times` completely ?
(i've rebased and squashed, so I think the branch is ready for merging now)
