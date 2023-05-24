From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conda: use chroot instead of bubblewrap
Date: Wed, 24 May 2023 02:06:23 +0000
Message-ID: <233614.c1560357979@nixpkgs.nixlore.dev>
In-Reply-To: <233614@nixpkgs.nixlore.dev>
References: <233614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233614#issuecomment-1560357979
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I might have made a mistake, and the issue could have been fixed by #233209, which should be in both master and 23.05 now. @Xe do you mind testing whether conda works without this PR? thanks
