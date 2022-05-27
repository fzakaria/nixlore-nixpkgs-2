From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: 2.5.0 -> 2.5.1
Date: Fri, 27 May 2022 20:12:02 +0000
Message-ID: <174757.r988065628@nixpkgs.nixlore.dev>
In-Reply-To: <174757@nixpkgs.nixlore.dev>
References: <174757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174757#pullrequestreview-988065628
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I cherry-picked this PR onto master as of 2022-Apr-24 on aarch64-linux and built it with `{ withPdfReader = false; withMediaPlayback = false; }`. Started up qutebrowser (on sway) and things seemed to work fine.

Reviewed-by: ghost <ghost@users.noreply.github.com>
