From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shticker-book-unwritten: init at 1.0.3
Date: Fri, 19 Mar 2021 22:20:53 +0000
Message-ID: <115422.r616826656@nixpkgs.nixlore.dev>
In-Reply-To: <115422@nixpkgs.nixlore.dev>
References: <115422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115422#pullrequestreview-616826656
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would almost break this out into an `unwrapped.nix` and a `default.nix` to just separate the package concerns.
