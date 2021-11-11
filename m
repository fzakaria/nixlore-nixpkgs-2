From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvscode-server: init at 1.62.0
Date: Thu, 11 Nov 2021 01:06:07 +0000
Message-ID: <145012.c965900783@nixpkgs.nixlore.dev>
In-Reply-To: <145012@nixpkgs.nixlore.dev>
References: <145012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145012#issuecomment-965900783
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting, it seems like the auth is arguably both better and worse for this build than code-server. Better in that it feels like it actually enforces it a bit, and worse in that it's harder to just throw behind an auth'd proxy.
