From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/attrsets: merge concatMapAttrs recursively
Date: Tue, 20 Dec 2022 02:57:31 +0000
Message-ID: <206965.c1358771117@nixpkgs.nixlore.dev>
In-Reply-To: <206965@nixpkgs.nixlore.dev>
References: <206965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206965#issuecomment-1358771117
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would suggest having an additional `concatMapAttrsRecursive` function instead
