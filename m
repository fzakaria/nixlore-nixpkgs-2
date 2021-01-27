From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib/attrsets: add cartesianProductOfSets function
Date: Wed, 27 Jan 2021 11:25:40 +0000
Message-ID: <110787.c768221009@nixpkgs.nixlore.dev>
In-Reply-To: <110787@nixpkgs.nixlore.dev>
References: <110787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110787#issuecomment-768221009
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tfc Do you think that this function could be implemented in terms of `crossLists` or vice versa? Or do they overlap so much that its not worth having both?
