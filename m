From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] raycast: init at 1.48.9
Date: Tue, 28 Mar 2023 12:30:13 +0000
Message-ID: <223495.c1486800799@nixpkgs.nixlore.dev>
In-Reply-To: <223495@nixpkgs.nixlore.dev>
References: <223495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223495#issuecomment-1486800799
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I appreciate this as a raycast user, but IMO we should avoid having packages depend on user infrastructure like this. I like your action approach, but could you host the artifacts on the internet archive? In the past, we've used it for packages without a stable download endpoint.

See: https://archive.org/developers/tutorial-create-item.html
