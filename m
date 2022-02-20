From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dino: 0.2.2 -> 0.3.0
Date: Sun, 20 Feb 2022 14:14:47 +0000
Message-ID: <159859.c1046247090@nixpkgs.nixlore.dev>
In-Reply-To: <159859@nixpkgs.nixlore.dev>
References: <159859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159859#issuecomment-1046247090
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What do you folks think of already backporting this instead? AFAIK there are no plans for continued maintenance and backports of potential security fixes to 0.2.x releases, and none of the changes are breaking.

That'd imply removing the 22.05 changelog line again though, as then the release isn't anything exclusively new.
