From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Should I PR 100 typo fixes?
Date: Tue, 11 Jan 2022 20:27:40 +0000
Message-ID: <154300.c1010333859@nixpkgs.nixlore.dev>
In-Reply-To: <154300@nixpkgs.nixlore.dev>
References: <154300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154300#issuecomment-1010333859
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From my point of view could typos in `description` be fixed in one PR. Often multiple PRs are made for such changes to keep the commits grouped and made it possible to do the reviewing in smaller portions.

Fixing typos in patch files is a different case. Patches are often downloaded from the upstream project or other distributions. If possible, should issues fixed upstream that all consumers can profit.
