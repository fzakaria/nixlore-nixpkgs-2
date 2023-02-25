From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdkafka: 1.9.2 -> 2.0.2
Date: Sat, 25 Feb 2023 22:58:50 +0000
Message-ID: <211956.c1445222632@nixpkgs.nixlore.dev>
In-Reply-To: <211956@nixpkgs.nixlore.dev>
References: <211956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211956#issuecomment-1445222632
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 211956` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- collectd
- kafka-delta-ingest
- python310Packages.streamz
- qemu_full

  10 packages built:

- haskellPackages.haskakafka
- haskellPackages.hw-kafka-client
- haskellPackages.hw-kafka-conduit
- haskellPackages.pipes-kafka
- kcat
- libserdes
- python310Packages.confluent-kafka
- python311Packages.confluent-kafka
- rdkafka
- vector
