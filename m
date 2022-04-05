From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.qiskit-ibmq-provider: 0.18.3 -> 0.19.0
Date: Tue, 05 Apr 2022 01:42:42 +0000
Message-ID: <167243.c1088185831@nixpkgs.nixlore.dev>
In-Reply-To: <167243@nixpkgs.nixlore.dev>
References: <167243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167243#issuecomment-1088185831
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing, b/c the main ``python3Packages.qiskit`` package expects a certain locked set of versions for subpackages like ``qiskit-ibmq-provider``. Will put out an update PR for ``python3Packages.qiskit`` later, and one for this subpackage when it's rolled up into a new ``python3Packages.qiskit`` release.
