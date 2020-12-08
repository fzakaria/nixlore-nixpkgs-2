From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] doc/gnome: Port to Markdown
Date: Tue, 08 Dec 2020 04:45:28 +0000
Message-ID: <105284.r546741847@nixpkgs.nixlore.dev>
In-Reply-To: <105284@nixpkgs.nixlore.dev>
References: <105284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105284#pullrequestreview-546741847
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Code, rendering, and diff with master manual all look good.

Adding patches to the regular pandoc derivation is kind of a bit of a departure from our regular policies, but those patches are in master, and we should be able to clean that up in a bit, and it seems nice if people want to do stuff with the manual to not have to know some special argument to pass, so I'm going to merge it.

Reviewed-by: ryantm <ryantm@users.noreply.github.com>
