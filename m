From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thanos: pin to Go 1.19
Date: Sat, 13 May 2023 19:40:42 +0000
Message-ID: <231624.c1546737501@nixpkgs.nixlore.dev>
In-Reply-To: <231624@nixpkgs.nixlore.dev>
References: <231624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231624#issuecomment-1546737501
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@risicle would it make sense to add the prometheus test as a passthru.tests for the various packages that are tested in this test? I'm not sure what's the best practice here.
