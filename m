From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vvvvvv: init at 2.3.6
Date: Sat, 04 Jun 2022 11:19:57 +0000
Message-ID: <176140.r995796393@nixpkgs.nixlore.dev>
In-Reply-To: <176140@nixpkgs.nixlore.dev>
References: <176140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176140#pullrequestreview-995796393
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 176140` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built:

- backintime
- backintime-common
- encfs
- tinyxml-2
- vvvvvv

Both the full game & the Make and Play edition play fine. Would it make sense to add a top-level entry for the latter & explain its differences with an `optionalString`'d addition to the descriptions?

Reviewed-by: OPNA2608 <OPNA2608@users.noreply.github.com>
