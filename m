From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xgboost: checkPhase demands GPUs when built with cudaSupport
Date: Fri, 08 Apr 2022 22:57:19 +0000
Message-ID: <167931.c1093446245@nixpkgs.nixlore.dev>
In-Reply-To: <167931@nixpkgs.nixlore.dev>
References: <167931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167931#issuecomment-1093446245
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If there's nothing we can do to skip individual tests, then I guess we'll just have to turn on checkPhase for xgboost.
