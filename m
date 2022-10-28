From: "sengaya" <sengaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.ansible-lint: 6.8.2 -> 6.8.4
Date: Fri, 28 Oct 2022 08:52:58 +0000
Message-ID: <198133.c1294720412@nixpkgs.nixlore.dev>
In-Reply-To: <198133@nixpkgs.nixlore.dev>
References: <198133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198133#issuecomment-1294720412
X-GitHub-Login: sengaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@onny thanks for the notice! It looks like `pip` needs to be part of the `propagatedBuildInputs`. I have a fix ready, but I think I do not have permission to push it to this PR. In doubt, I'll create a new PR.
