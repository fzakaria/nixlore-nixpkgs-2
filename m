From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binutils 2.35.1 -> 2.36.1
Date: Thu, 04 Mar 2021 19:52:35 +0000
Message-ID: <114990.c790887513@nixpkgs.nixlore.dev>
In-Reply-To: <114990@nixpkgs.nixlore.dev>
References: <114990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114990#issuecomment-790887513
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, past binutils bumps have been pretty breaking right? Should this have a hydra job?

Yeah, past binutils bumps were an intense uphill battle requiring multiple people to collaborate over weeks to get them in shape. I speak from experience :P 

This needs a hydra job, and I'll be (positively!) surprised if it doesn't need significant work to fix all the breakages.
