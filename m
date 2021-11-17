From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyscard: fix tests on darwin
Date: Wed, 17 Nov 2021 21:43:23 +0000
Message-ID: <146428.r809170520@nixpkgs.nixlore.dev>
In-Reply-To: <146428@nixpkgs.nixlore.dev>
References: <146428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146428#pullrequestreview-809170520
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. The patch will fail with the next update, which is a good way to ensure that it gets removed. And the patch content is innocuous, especially as it is located in the tests.

Thanks for the PR, I hope it gets merged soon :)

Reviewed-by: layus <layus@users.noreply.github.com>
