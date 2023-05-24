From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdkafka: 2.0.2 -> 2.1.1
Date: Wed, 24 May 2023 00:39:51 +0000
Message-ID: <226688.c1560298458@nixpkgs.nixlore.dev>
In-Reply-To: <226688@nixpkgs.nixlore.dev>
References: <226688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226688#issuecomment-1560298458
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 226688` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  8 packages marked as broken and skipped:

- collectd
- kafka-delta-ingest
- ntopng
- python310Packages.streamz
- python310Packages.streamz.dist
- python311Packages.streamz
- python311Packages.streamz.dist
- qemu_full

  17 packages built:

- haskellPackages.haskakafka
- haskellPackages.haskakafka.doc
- haskellPackages.hw-kafka-client
- haskellPackages.hw-kafka-client.doc
- haskellPackages.hw-kafka-conduit
- haskellPackages.hw-kafka-conduit.doc
- haskellPackages.pipes-kafka
- haskellPackages.pipes-kafka.doc
- kcat
- libserdes
- libserdes.dev
- python310Packages.confluent-kafka
- python310Packages.confluent-kafka.dist
- python311Packages.confluent-kafka
- python311Packages.confluent-kafka.dist
- rdkafka
- vector
