From: "GuillaumeDesforges" <GuillaumeDesforges@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't build Pytorch
Date: Sun, 07 Jun 2020 12:08:35 +0000
Message-ID: <89403.c640208295@nixpkgs.nixlore.dev>
In-Reply-To: <89403@nixpkgs.nixlore.dev>
References: <89403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89403#issuecomment-640208295
X-GitHub-Login: GuillaumeDesforges
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your log (python37Packages.pytorchWithCuda.log) gives exactly the same error for the same symbol...

So if you now say:

> Looks like pytorch and batchgenerators build fine on master with Pillow 7.1.2.

I'll try to rerun a build now
