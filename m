From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fail2ban: add manpages to output
Date: Sun, 29 Jan 2023 15:55:00 +0000
Message-ID: <210300.r1274237298@nixpkgs.nixlore.dev>
In-Reply-To: <210300@nixpkgs.nixlore.dev>
References: <210300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210300#pullrequestreview-1274237298
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Patch works fine so far, possibly we could make a `man` output, like some a lot other packages have, currently we drop the whole manual in the derivation. The size is limited (~60k) but still something.

Reviewed-by: Shawn8901 <Shawn8901@users.noreply.github.com>
