From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 22.1.4 -> 22.1.5
Date: Wed, 10 Aug 2022 13:58:24 +0000
Message-ID: <185699.r1068333910@nixpkgs.nixlore.dev>
In-Reply-To: <185699@nixpkgs.nixlore.dev>
References: <185699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185699#pullrequestreview-1068333910
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

On linux-x86_64, `mesa` builds for me. I cannot test for downstream breakage as it's staging. Merging this would be good to let hydra test it fully. Seems good to me for this purpose. If someone else (@vcunat maybe?) approves this, I'd be fine merging this.

Reviewed-by: superherointj <superherointj@users.noreply.github.com>
