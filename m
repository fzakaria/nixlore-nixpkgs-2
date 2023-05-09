From: "bmillwood" <bmillwood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boinc: Make xss optional
Date: Tue, 09 May 2023 16:59:05 +0000
Message-ID: <203272.c1540539483@nixpkgs.nixlore.dev>
In-Reply-To: <203272@nixpkgs.nixlore.dev>
References: <203272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203272#issuecomment-1540539483
X-GitHub-Login: bmillwood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(sorry for forgetting about this for a while)

> I wonder if we should create a new package like boinc-no-idle-detection and then make that the default for the NixOS module.

Yeah, possibly. Do you want me to try to put that together as part of this PR, or can we go ahead with this one as-is? (I was trying to get away with a small PR because it saves me having to form a more detailed understanding of the broader nixpkgs infra, especially the tests :) )
