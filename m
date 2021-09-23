From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paperless-ng: fix redis connection
Date: Thu, 23 Sep 2021 08:33:16 +0000
Message-ID: <138438.c925607461@nixpkgs.nixlore.dev>
In-Reply-To: <138438@nixpkgs.nixlore.dev>
References: <138438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138438#issuecomment-925607461
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No idea, it looks like somehow the consumed file is incomplete or corrupted as it fails here: https://github.com/jonaswinkler/paperless-ng/blob/cd43bc1f660f081325c3d03e758cf9436d3e604f/src/documents/tests/test_management_consumer.py#L78
