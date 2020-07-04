From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caprine: init at 2.48.0
Date: Sat, 04 Jul 2020 19:04:01 +0000
Message-ID: <92289.c653800488@nixpkgs.nixlore.dev>
In-Reply-To: <92289@nixpkgs.nixlore.dev>
References: <92289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92289#issuecomment-653800488
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The resulting output contains unnecessary dev dependencies, but there is currently no way to work around this using node2nix. See https://github.com/svanderburg/node2nix/issues/149.
