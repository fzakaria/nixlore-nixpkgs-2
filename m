From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nzbget: add declarative configuration
Date: Mon, 16 Aug 2021 15:43:29 +0000
Message-ID: <134252.r730864482@nixpkgs.nixlore.dev>
In-Reply-To: <134252@nixpkgs.nixlore.dev>
References: <134252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134252#pullrequestreview-730864482
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Overall not a big fan of the approach here because of the added complication to the module. Too much `bash` scripting for my tastes... 

Is there any way we can merge the feature(s) of this PR with the simplicity of #132722?
