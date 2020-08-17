From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.qiskit: 0.19.6 -> 0.20.0 & update components
Date: Mon, 17 Aug 2020 20:51:42 +0000
Message-ID: <95713.c675108229@nixpkgs.nixlore.dev>
In-Reply-To: <95713@nixpkgs.nixlore.dev>
References: <95713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95713#issuecomment-675108229
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Addressed all comments. Building locally now. Only outstanding item IMHO is maybe running self-test on ``muparserx`` (WIP).

🤦 on changing ``retworkx = toPythonModule ...``, did it in my ``nur-packages`` but forgot here... Fixed.
