From: "samhug" <samhug@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntopng: fix missing static assets
Date: Sat, 17 Jun 2023 15:56:14 +0000
Message-ID: <238162.c1595793428@nixpkgs.nixlore.dev>
In-Reply-To: <238162@nixpkgs.nixlore.dev>
References: <238162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238162#issuecomment-1595793428
X-GitHub-Login: samhug
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Your PR message explains the situation better than the commit message. Copy it?

I've updated the commit message to match the PR


> Looks like the patch is missing some bits?

Unsure what the missing bits are unless this was referring to the commit message also. Fetching sub-modules and then updating the source hash to match was really the only change needed.
