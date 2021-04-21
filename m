From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems.doubles.all: reorganize
Date: Wed, 21 Apr 2021 14:02:33 +0000
Message-ID: <119833.c824086872@nixpkgs.nixlore.dev>
In-Reply-To: <119833@nixpkgs.nixlore.dev>
References: <119833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119833#issuecomment-824086872
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm fine with rearranging the big lists, but I think all lists below should be calculated not handwritten. This is important to ensure that the predicates and the platforms list stay in sync.
