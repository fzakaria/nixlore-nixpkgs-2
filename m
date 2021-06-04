From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/test-driver: Run commands with pipefail set
Date: Fri, 04 Jun 2021 22:31:08 +0000
Message-ID: <125683.c855053942@nixpkgs.nixlore.dev>
In-Reply-To: <125683@nixpkgs.nixlore.dev>
References: <125683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125683#issuecomment-855053942
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure! I had to unbreak the `nginx` test for it to even evaluate.

@GrahamcOfBorg test cassandra_3_11 xandikos avahi  nginx docker-tools discourse keycloak networking prometheus-exporters ceph-multi-node ceph-single-node
