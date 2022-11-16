From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] himalaya-vim: fix build
Date: Wed, 16 Nov 2022 15:26:35 +0000
Message-ID: <201387.c1317198048@nixpkgs.nixlore.dev>
In-Reply-To: <201387@nixpkgs.nixlore.dev>
References: <201387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201387#issuecomment-1317198048
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Duplicate of #195927 ... it can be moved the the scripts that automatically keep Vim stuff up-to-date

...or do you @divanorama think that it would be better to keep it pinned separately? I could see the argument that Himalaya version matters a lot, but the maintainer is keeping separate branches for stability. If you think my merge request for putting it in the automatic-update category is preferred, could you review it? It's been open for a while, and the review I got missed that there's a bug in the Python script.
