From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cvxpy: fix Darwin build
Date: Fri, 07 May 2021 20:50:31 +0000
Message-ID: <122100.r654862868@nixpkgs.nixlore.dev>
In-Reply-To: <122100@nixpkgs.nixlore.dev>
References: <122100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122100#pullrequestreview-654862868
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 122100` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  10 packages marked as broken and skipped:

- python38Packages.qiskit
- python38Packages.qiskit-aer
- python38Packages.qiskit-aqua
- python38Packages.qiskit-ibmq-provider
- python38Packages.qiskit-ignis
- python39Packages.qiskit
- python39Packages.qiskit-aer
- python39Packages.qiskit-aqua
- python39Packages.qiskit-ibmq-provider
- python39Packages.qiskit-ignis

  2 packages built:

- python38Packages.cvxpy
- python39Packages.cvxpy

(Ran using https://github.com/jtojnar/nixpkgs-fastmac)

Reviewed-by: rmcgibbo <rmcgibbo@users.noreply.github.com>
