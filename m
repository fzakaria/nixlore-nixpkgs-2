From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [20.09] postgresql: 9.5.23 -> 9.5.24, 9.6.19 -> 9.6.20, 10.14 -> 10.15, 11.9 -> 11.10, 12.4 -> 12.5
Date: Wed, 06 Jan 2021 11:41:50 +0000
Message-ID: <108495.r562635133@nixpkgs.nixlore.dev>
In-Reply-To: <108495@nixpkgs.nixlore.dev>
References: <108495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108495#pullrequestreview-562635133
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM
I removed `stabilize-timetz-dst.patch` because it was already included in the release https://github.com/postgres/postgres/commit/4a071afbd056282746a5bc9362e87f579a56402d

Reviewed-by: marsam <marsam@users.noreply.github.com>
