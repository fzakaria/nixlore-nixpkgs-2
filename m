From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixVersions.nix_2_11: init at 2.11.0
Date: Tue, 30 Aug 2022 08:16:53 +0000
Message-ID: <188777.c1231318246@nixpkgs.nixlore.dev>
In-Reply-To: <188777@nixpkgs.nixlore.dev>
References: <188777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188777#issuecomment-1231318246
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Observation: If that commit was a separate PR it'd make backporting to stable easier (just label the PR).

- two PRs to master (must be merged in order), automated backport
- one PR to master, manual backport

So either way people still need to do two PRs except opening two on master is more complicated?
