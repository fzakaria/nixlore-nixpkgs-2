From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcef: remove i686-linux from platforms
Date: Tue, 04 Apr 2023 15:58:13 +0000
Message-ID: <224671.r1371309045@nixpkgs.nixlore.dev>
In-Reply-To: <224671@nixpkgs.nixlore.dev>
References: <224671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224671#pullrequestreview-1371309045
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we are missing a throw here since the error we are trying to fix is a syntax error, not a build error
