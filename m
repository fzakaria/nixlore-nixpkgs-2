From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] Update haskellPackages
Date: Mon, 10 May 2021 11:14:58 +0000
Message-ID: <122286.c836568311@nixpkgs.nixlore.dev>
In-Reply-To: <122286@nixpkgs.nixlore.dev>
References: <122286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122286#issuecomment-836568311
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current state has been like this for years. So it will probably fine if we keep it for a while longer. Considering that we have 2 weeks left until branch-off now is not the time to make rush decisions breaking packages.

So I suggest to let this rest until after branch-off and then we find a more principled solution.

I fear there is a consensus that we somehow need to default to regard this packages as unfree but should find an easy solution to override them with their correct license, once we have figured the license out.
