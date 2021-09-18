From: "anirudhb" <anirudhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Vim remove share/runtime/NAME prefix from the installed folder
Date: Sat, 18 Sep 2021 01:46:33 +0000
Message-ID: <136429.c922158222@nixpkgs.nixlore.dev>
In-Reply-To: <136429@nixpkgs.nixlore.dev>
References: <136429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136429#issuecomment-922158222
X-GitHub-Login: anirudhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#138349 should fix the issue for the vim-plug side. Looks like vim-plug doesn't like the `/.`.
