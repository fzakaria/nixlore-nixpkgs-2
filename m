From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdkafka: Add zstd support
Date: Wed, 07 Jul 2021 10:09:50 +0000
Message-ID: <129520.c875476065@nixpkgs.nixlore.dev>
In-Reply-To: <129520@nixpkgs.nixlore.dev>
References: <129520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129520#issuecomment-875476065
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129520` at 0e2591aa run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- clickhouse
- python38Packages.streamz
- python39Packages.streamz

  7 packages skipped due to time constraints:

- bareos
- ceph (ceph-dev)
- ceph-client
- ceph-csi
- libceph
- qemu_full
- vector

  13 packages built successfully:

- collectd
- collectd-data
- haskellPackages.haskakafka
- haskellPackages.hw-kafka-client
- haskellPackages.hw-kafka-conduit
- haskellPackages.mu-kafka
- haskellPackages.pipes-kafka
- kafkacat
- libserdes
- python38Packages.confluent-kafka
- python39Packages.confluent-kafka
- rdkafka
- rsyslog

--------

Result of `nixpkgs-review pr 129520` at 0e2591aa run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages skipped due to time constraints:

- bareos
- ceph (ceph-dev)
- ceph-client
- ceph-csi
- clickhouse
- libceph
- qemu_full
- sambaFull (samba4Full)
- vector

  17 packages built successfully:

- collectd
- collectd-data
- haskellPackages.haskakafka
- haskellPackages.hw-kafka-client
- haskellPackages.hw-kafka-conduit
- haskellPackages.mu-kafka
- haskellPackages.pipes-kafka
- kafkacat
- libserdes
- php74Extensions.rdkafka
- php80Extensions.rdkafka
- python38Packages.confluent-kafka
- python38Packages.streamz
- python39Packages.confluent-kafka
- python39Packages.streamz
- rdkafka
- rsyslog
