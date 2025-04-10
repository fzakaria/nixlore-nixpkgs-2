From: "cybardev" <cybardev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guayadeque: init at 0.4.7
Date: Thu, 10 Apr 2025 21:57:32 +0000
Message-ID: <237007.c2795252899@nixpkgs.nixlore.dev>
In-Reply-To: <237007@nixpkgs.nixlore.dev>
References: <237007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237007#issuecomment-2795252899
X-GitHub-Login: cybardev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Might want to consider changing the `homepage` metadata to point to the new GitHub. That domain now redirects to something... completely unrelated.

Also I wonder if `unix` is the right platform. Some of the dependencies might be Linux-only. I tried to build on M1 MacBook Air (2020) and it failed.
