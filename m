From: "sveitser" <sveitser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] black: 21.12b0 -> 22.1.0
Date: Thu, 03 Feb 2022 08:07:23 +0000
Message-ID: <157800.r871483579@nixpkgs.nixlore.dev>
In-Reply-To: <157800@nixpkgs.nixlore.dev>
References: <157800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157800#pullrequestreview-871483579
X-GitHub-Login: sveitser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Had a look at the dependencies and I think we don't need `attrs` anymore. https://github.com/psf/black/commit/31f4105731c9e5a6930905d358b62b2b834b940b

Apart from that LGTM, thanks!
