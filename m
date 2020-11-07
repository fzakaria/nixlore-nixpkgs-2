From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caprine: init at 2.48.0
Date: Sat, 07 Nov 2020 16:17:43 +0000
Message-ID: <92289.c723464655@nixpkgs.nixlore.dev>
In-Reply-To: <92289@nixpkgs.nixlore.dev>
References: <92289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92289#issuecomment-723464655
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, the closure size is unnecessarily large because of all the included dev dependencies. If I find a better way to build this I will submit a new PR.
