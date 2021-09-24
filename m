From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] update cudatoolkit (11.3/11.4), cuddn and cutensor
Date: Fri, 24 Sep 2021 22:02:36 +0000
Message-ID: <137553.c926942421@nixpkgs.nixlore.dev>
In-Reply-To: <137553@nixpkgs.nixlore.dev>
References: <137553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137553#issuecomment-926942421
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, we wanted to add 11.3 and 11.4 first without changing the default version in https://github.com/NixOS/nixpkgs/pull/136655, in case any issues came up. Now that that's merged, we can fix the merge conflicts and go ahead with the full rollout to cuda/cudnn/cutensor 11.4 here if you're up to it.
