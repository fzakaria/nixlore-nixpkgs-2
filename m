From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] famistudio: 4.0.4 -> 4.0.6
Date: Sat, 31 Dec 2022 13:44:55 +0000
Message-ID: <207251.r1233356783@nixpkgs.nixlore.dev>
In-Reply-To: <207251@nixpkgs.nixlore.dev>
References: <207251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207251#pullrequestreview-1233356783
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 207251` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- darwin.builder

  1 package built:

- famistudio

Not sure why it thinks `darwin.builder` is relevant to this PR but LGTM otherwise: Launches, audio works, can play modules.

Reviewed-by: OPNA2608 <OPNA2608@users.noreply.github.com>
