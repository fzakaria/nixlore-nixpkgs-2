From: "mvnetbiz" <mvnetbiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpra: 4.1.3 -> 4.2
Date: Sat, 22 May 2021 12:36:27 +0000
Message-ID: <123901.c846402317@nixpkgs.nixlore.dev>
In-Reply-To: <123901@nixpkgs.nixlore.dev>
References: <123901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123901#issuecomment-846402317
X-GitHub-Login: mvnetbiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like to add a NixOS module for the Xpra system service, but it would require a lot of more patching in the derivation to get it to build the service files and stuff correctly. I think it is best to just get manually starting sessions working for now.
