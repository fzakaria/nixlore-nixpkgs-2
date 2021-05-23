From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octave.buildEnv: Handle better no packages situation
Date: Sun, 23 May 2021 13:58:12 +0000
Message-ID: <123984.r666271393@nixpkgs.nixlore.dev>
In-Reply-To: <123984@nixpkgs.nixlore.dev>
References: <123984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123984#pullrequestreview-666271393
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good! Tested your changes, and everything is working properly. 
Octave passes its own test suite and when packages are specified, they still pass their testing suites as well.

Reviewed-by: ravenjoad <ravenjoad@users.noreply.github.com>
