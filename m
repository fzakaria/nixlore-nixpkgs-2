From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nfsd: run rpc-statd as a normal user
Date: Sun, 06 Sep 2020 13:52:15 +0000
Message-ID: <96844.c687795219@nixpkgs.nixlore.dev>
In-Reply-To: <96844@nixpkgs.nixlore.dev>
References: <96844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96844#issuecomment-687795219
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Very good points - I totally missed those `mkdir`s @aanderse. It's been cleaned up now and some docs added too.
