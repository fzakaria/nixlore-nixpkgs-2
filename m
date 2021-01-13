From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/droidcam: init
Date: Wed, 13 Jan 2021 12:24:52 +0000
Message-ID: <109267.r567168182@nixpkgs.nixlore.dev>
In-Reply-To: <109267@nixpkgs.nixlore.dev>
References: <109267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109267#pullrequestreview-567168182
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have not tested, but generally LGTM :+1:

Should we add a NixOS test to make sure the kernel module stuff is all working (ie. the app doesn't crash)? Maybe? I'm not sure if that provides much value or not...
