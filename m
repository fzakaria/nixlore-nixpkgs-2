From: "charlieshanley" <charlieshanley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] update blink and add related tool sipclients3
Date: Mon, 13 Sep 2021 16:32:24 +0000
Message-ID: <136924.c918367853@nixpkgs.nixlore.dev>
In-Reply-To: <136924@nixpkgs.nixlore.dev>
References: <136924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136924#issuecomment-918367853
X-GitHub-Login: charlieshanley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000, thank you for the review!

I committed most of the changes you requested. What remains outstanding are the issues with missing tags and/or version numbers not reflecting commits we need in the upstream repos.

As I mentioned in another comment, I have contacted them about that. If upstream does not respond immediately, shall we proceed by removing reference to version numbers that are arguably misleading (IE use only the commit hashes)?
