From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.yfinance: 0.1.69 -> 0.1.70
Date: Fri, 11 Feb 2022 17:33:59 +0000
Message-ID: <159253.r880483205@nixpkgs.nixlore.dev>
In-Reply-To: <159253@nixpkgs.nixlore.dev>
References: <159253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159253#pullrequestreview-880483205
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/159253

5 packages failed to build:
python310Packages.qiskit-aqua python310Packages.qiskit-finance python39Packages.qiskit python39Packages.qiskit-aqua python39Packages.qiskit-finance

2 packages built:
python310Packages.yfinance python39Packages.yfinance
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
