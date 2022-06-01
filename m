From: "Dettorer" <Dettorer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix markdown-preview-nvim
Date: Wed, 01 Jun 2022 10:03:52 +0000
Message-ID: <175708.c1143397049@nixpkgs.nixlore.dev>
In-Reply-To: <175708@nixpkgs.nixlore.dev>
References: <175708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175708#issuecomment-1143397049
X-GitHub-Login: Dettorer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There we go, just had to set `TMPDIR` to something outside of a ramfs and be patient. Everything looks fine to me and ready for review
