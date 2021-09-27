From: "dguibert" <dguibert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] update cudatoolkit (11.3/11.4), cuddn and cutensor
Date: Mon, 27 Sep 2021 13:00:31 +0000
Message-ID: <137553.c927850338@nixpkgs.nixlore.dev>
In-Reply-To: <137553@nixpkgs.nixlore.dev>
References: <137553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137553#issuecomment-927850338
X-GitHub-Login: dguibert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi, we wanted to add 11.3 and 11.4 first without changing the default version in #136655, in case any issues came up. Now that that's merged, we can fix the merge conflicts and go ahead with the full rollout to cuda/cudnn/cutensor 11.4 here if you're up to it.

Hi, I've rebased this on top the new master including #136655. Hope it is what you intent.
