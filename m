From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/resolved: fix systemd-resolve user group assignment
Date: Mon, 26 Feb 2024 14:18:37 +0000
Message-ID: <91727.c1964254611@nixpkgs.nixlore.dev>
In-Reply-To: <91727@nixpkgs.nixlore.dev>
References: <91727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91727#issuecomment-1964254611
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, so this PR looks correct, but unfortunately, a few months after this PR was submitted, someone else noticed this same issue, and submitted a different pull request that does the same thing: #102924. Since that other PR was merged, I’m going to go ahead and close this one. Feel free to reopen this PR if there’s something that I missed.
