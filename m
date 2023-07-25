From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: add package-option
Date: Tue, 25 Jul 2023 22:01:15 +0000
Message-ID: <213482.c1650620267@nixpkgs.nixlore.dev>
In-Reply-To: <213482@nixpkgs.nixlore.dev>
References: <213482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213482#issuecomment-1650620267
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also find `null` much cleaner. Then it's also "documented" via the type system while `pkgs.emptyDirectory` feels **super** hacky.
