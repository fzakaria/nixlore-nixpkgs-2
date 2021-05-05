From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-dendrite: init at 0.3.11
Date: Wed, 05 May 2021 01:16:06 +0000
Message-ID: <109561.c832354414@nixpkgs.nixlore.dev>
In-Reply-To: <109561@nixpkgs.nixlore.dev>
References: <109561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109561#issuecomment-832354414
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a WIP branch with tests, but as this is my first time writing tests for a nixos module, I am having a bit of difficulty debugging. I'm happy to open the draft PR today for feedback, and will address additional feedback to continue to improve the module. FWIW I think this is a valuable module as-is as it makes matrix homeserver hosting much more accessible (synapse is a resource hog, and is infeasible to run on a raspberry pi as many do with znc bouncers.

@Infinisil I was happy to stick through the review process, and thank you for continuing to provide feedback throughout it as well :) I learned a lot too!
