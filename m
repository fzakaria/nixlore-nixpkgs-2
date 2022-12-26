From: "alekseysidorov" <alekseysidorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo2junit: init at 0.1.12
Date: Mon, 26 Dec 2022 10:00:23 +0000
Message-ID: <170754.c1365049151@nixpkgs.nixlore.dev>
In-Reply-To: <170754@nixpkgs.nixlore.dev>
References: <170754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170754#issuecomment-1365049151
X-GitHub-Login: alekseysidorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you fix the merge conflicts?

Yep, I updated version, and I replaced  `fetchFromGithub` by the `fetchCrate` because the author doesn't tag releases.
