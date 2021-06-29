From: "chpatrick" <chpatrick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome Flashback Error while upgrading to 21.05
Date: Tue, 29 Jun 2021 12:51:37 +0000
Message-ID: <128548.c870571951@nixpkgs.nixlore.dev>
In-Reply-To: <128548@nixpkgs.nixlore.dev>
References: <128548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128548#issuecomment-870571951
X-GitHub-Login: chpatrick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar do you think we should backport my PR wholesale to 21.05? It shouldn't break any existing setups, but it would fix this issue and also make the default applets available. We would also want your follow-up commit b2f86e66629d1d05a7da7dfff5bf18353bf7968e.
