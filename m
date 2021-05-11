From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: scikit: random segmentation faults in hydra (
Date: Tue, 11 May 2021 14:11:58 +0000
Message-ID: <121988.c838545928@nixpkgs.nixlore.dev>
In-Reply-To: <121988@nixpkgs.nixlore.dev>
References: <121988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121988#issuecomment-838545928
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like an imminent fix for that issue in joblib is not in the cards, so I'd say that we should disable that test and include a comment that points to the relevant GitHub issues.
