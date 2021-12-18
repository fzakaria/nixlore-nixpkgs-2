From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-providers.teleport: 7.3.0 -> 8.0.6
Date: Sat, 18 Dec 2021 11:32:09 +0000
Message-ID: <150964.c997189397@nixpkgs.nixlore.dev>
In-Reply-To: <150964@nixpkgs.nixlore.dev>
References: <150964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150964#issuecomment-997189397
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `teleport` itself doesn't build on macos at the moment, so this change prevents this building there. Guess it just means we need to fix `teleport`.

Ah, that sucks. I'll see if I can get a Mac machine to debug the failure.
