From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.bc-python-hcl2: 0.3.39 -> 0.3.40
Date: Mon, 16 May 2022 18:41:54 +0000
Message-ID: <173221.r974416910@nixpkgs.nixlore.dev>
In-Reply-To: <173221@nixpkgs.nixlore.dev>
References: <173221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173221#pullrequestreview-974416910
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

regression in checkov

```
       > ERROR: Could not find a version that satisfies the requirement bc-python-hcl2==0.3.39 (from checkov) (from versions: none)
       > ERROR: No matching distribution found for bc-python-hcl2==0.3.39
       >
       For full logs, run 'nix log /nix/store/ydcj3qiksp53g0zz9kmyxjkw5cfqgq3l-checkov-2.0.1140.drv
