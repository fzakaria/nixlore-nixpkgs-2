From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: enable keylocation=http://
Date: Wed, 19 Apr 2023 16:12:44 +0000
Message-ID: <226871.r1392432597@nixpkgs.nixlore.dev>
In-Reply-To: <226871@nixpkgs.nixlore.dev>
References: <226871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226871#pullrequestreview-1392432597
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This change seems mostly fine and interesting, thank you for the test. I would need a comment/explanation (in the code ideally) for why we disable the dynamic loading of libcurl.
