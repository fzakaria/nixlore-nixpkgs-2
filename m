From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.mlflow: mark insecure
Date: Thu, 30 Mar 2023 20:41:31 +0000
Message-ID: <223828.c1490924523@nixpkgs.nixlore.dev>
In-Reply-To: <223828@nixpkgs.nixlore.dev>
References: <223828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223828#issuecomment-1490924523
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CVE-2023-1177 https://github.com/mlflow/mlflow/security/advisories/GHSA-xg73-94fp-g449 is criticial and allows remote file access.
