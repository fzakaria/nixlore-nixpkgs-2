From: "dschrempf" <dschrempf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] puddletag: remove chromaprint
Date: Thu, 08 Sep 2022 07:14:56 +0000
Message-ID: <190213.r1100211963@nixpkgs.nixlore.dev>
In-Reply-To: <190213@nixpkgs.nixlore.dev>
References: <190213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190213#pullrequestreview-1100211963
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi!

In principle, the PR is good. However, according to the puddletags README, chromaprint is a recommended dependency. Did you briefly check why `m2r` is broken? Can we probably fix that instead? If not, go ahead!
