From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpcap: fix build on NetBSD
Date: Sun, 18 Apr 2021 14:25:03 +0000
Message-ID: <119796.r638335719@nixpkgs.nixlore.dev>
In-Reply-To: <119796@nixpkgs.nixlore.dev>
References: <119796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119796#pullrequestreview-638335719
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, the worst outcome of this is converting an evaluation failure into a build failure for some platforms.

Reviewed-by: sternenseemann <sternenseemann@users.noreply.github.com>
