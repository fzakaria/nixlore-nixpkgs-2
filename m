From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracee: 0.9.2 -> 0.10.0
Date: Fri, 27 Jan 2023 16:28:45 +0000
Message-ID: <199512.c1406737840@nixpkgs.nixlore.dev>
In-Reply-To: <199512@nixpkgs.nixlore.dev>
References: <199512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199512#issuecomment-1406737840
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ci failed

```
error: builder for '/nix/store/hdmhzmxb67h3qdx6akr775n80b9wdnxp-tracee-integration-0.10.0.drv' failed with exit code 1;
       last 10 log lines:
       > Hunk #6 succeeded at 317 (offset 3 lines).
       > Hunk #7 succeeded at 377 (offset 3 lines).
       > Hunk #8 succeeded at 385 (offset 3 lines).
       > Hunk #9 succeeded at 410 (offset 3 lines).
       > Hunk #10 succeeded at 431 (offset 3 lines).
       > Hunk #11 succeeded at 690 (offset 71 lines).
       > applying patch /nix/store/p6mdp31va661r7z8yizhcs52w7wx2wcp-test-EventFilters-prefix-nix-friendly.patch
       > patching file tests/integration/integration_test.go
       > Hunk #1 FAILED at 246.
       > 1 out of 1 hunk FAILED -- saving rejects to file tests/integration/integration_test.go.rej
       For full logs, run 'nix log /nix/store/hdmhzmxb67h3qdx6akr775n80b9wdnxp-tracee-integration-0.10.0.drv'.
       ```
