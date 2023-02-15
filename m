From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "cppcheck: 2.9.3 -> 2.10"
Date: Wed, 15 Feb 2023 20:33:53 +0000
Message-ID: <216118.c1431994071@nixpkgs.nixlore.dev>
In-Reply-To: <216118@nixpkgs.nixlore.dev>
References: <216118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216118#issuecomment-1431994071
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Upgrade to 2.10 breaks a few packages

Where those broken because they run cppcheck as a linter? If so, that part should be removed.
