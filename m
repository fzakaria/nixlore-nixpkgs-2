From: "CedricFinance" <CedricFinance@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.boto: add a patch to fix a test
Date: Sat, 13 May 2023 09:40:46 +0000
Message-ID: <231637.c1546608701@nixpkgs.nixlore.dev>
In-Reply-To: <231637@nixpkgs.nixlore.dev>
References: <231637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231637#issuecomment-1546608701
X-GitHub-Login: CedricFinance
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python310Packages.amazon_kclpy
- python310Packages.amazon_kclpy.dist
- python311Packages.amazon_kclpy
- python311Packages.amazon_kclpy.dist

  29 packages built:

- datalad
- datalad.dist
- google-cloud-sdk-gce
- google-compute-engine
- google-compute-engine.dist
- kargo
- kargo.dist
- patroni
- patroni.dist
- python310Packages.boto
- python310Packages.boto.dist
- python310Packages.gcs-oauth2-boto-plugin
- python310Packages.gcs-oauth2-boto-plugin.dist
- python310Packages.google-compute-engine
- python310Packages.google-compute-engine.dist
- python310Packages.qds_sdk
- python310Packages.qds_sdk.dist
- python311Packages.boto
- python311Packages.boto.dist
- python311Packages.gcs-oauth2-boto-plugin
- python311Packages.gcs-oauth2-boto-plugin.dist
- python311Packages.google-compute-engine
- python311Packages.google-compute-engine.dist
- python311Packages.qds_sdk
- python311Packages.qds_sdk.dist
- toil
- toil.dist
- wal_e
- wal_e.dist
