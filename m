From: "wahjava" <wahjava@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] getmail6: 6.18.9 -> 6.18.10
Date: Tue, 20 Sep 2022 04:17:31 +0000
Message-ID: <191881.r1113120071@nixpkgs.nixlore.dev>
In-Reply-To: <191881@nixpkgs.nixlore.dev>
References: <191881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191881#pullrequestreview-1113120071
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good to me. A question though, why did you explicitly specify `refs/tags/v${version}` in line 13. I don't see anything in the upstream repository which would require this ?

Thanks!

Reviewed-by: wahjava <wahjava@users.noreply.github.com>
