From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql_16: init at 16.0
Date: Sat, 16 Sep 2023 20:26:40 +0000
Message-ID: <255446.c1722309292@nixpkgs.nixlore.dev>
In-Reply-To: <255446@nixpkgs.nixlore.dev>
References: <255446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255446#issuecomment-1722309292
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 255446` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages marked as broken and skipped:

- postgresql16JitPackages.age
- postgresql16JitPackages.cstore_fdw
- postgresql16JitPackages.pipelinedb
- postgresql16JitPackages.plv8
- postgresql16JitPackages.promscale_extension
- postgresql16Packages.age
- postgresql16Packages.cstore_fdw
- postgresql16Packages.pipelinedb
- postgresql16Packages.promscale_extension

  24 packages failed to build:

- postgresql16JitPackages.apache_datasketches
- postgresql16JitPackages.pg_auto_failover
- postgresql16JitPackages.pg_bigm
- postgresql16JitPackages.pg_hint_plan
- postgresql16JitPackages.pg_hll
- postgresql16JitPackages.pg_ivm
- postgresql16JitPackages.pgaudit
- postgresql16JitPackages.tds_fdw
- postgresql16JitPackages.temporal_tables
- postgresql16JitPackages.timescaledb
- postgresql16JitPackages.timescaledb-apache
- postgresql16JitPackages.timescaledb_toolkit
- postgresql16Packages.pg_auto_failover
- postgresql16Packages.pg_bigm
- postgresql16Packages.pg_hint_plan
- postgresql16Packages.pg_hll
- postgresql16Packages.pg_ivm
- postgresql16Packages.pgaudit
- postgresql16Packages.plv8
- postgresql16Packages.tds_fdw
- postgresql16Packages.temporal_tables
- postgresql16Packages.timescaledb
- postgresql16Packages.timescaledb-apache
- postgresql16Packages.timescaledb_toolkit

  65 packages built:

- postgresql16JitPackages.jsonb_deep_sum
- postgresql16JitPackages.periods
- postgresql16JitPackages.pg_cron
- postgresql16JitPackages.pg_ed25519
- postgresql16JitPackages.pg_net
- postgresql16JitPackages.pg_partman
- postgresql16JitPackages.pg_rational
- postgresql16JitPackages.pg_relusage
- postgresql16JitPackages.pg_repack
- postgresql16JitPackages.pg_safeupdate
- postgresql16JitPackages.pg_similarity
- postgresql16JitPackages.pg_topn
- postgresql16JitPackages.pgjwt
- postgresql16JitPackages.pgroonga
- postgresql16JitPackages.pgrouting
- postgresql16JitPackages.pgsql-http
- postgresql16JitPackages.pgtap
- postgresql16JitPackages.pgvector
- postgresql16JitPackages.plpgsql_check
- postgresql16JitPackages.plr
- postgresql16JitPackages.postgis
- postgresql16JitPackages.postgis.doc
- postgresql16JitPackages.repmgr
- postgresql16JitPackages.rum
- postgresql16JitPackages.smlar
- postgresql16JitPackages.tsearch_extras
- postgresql16JitPackages.wal2json
- postgresql16Packages.apache_datasketches
- postgresql16Packages.jsonb_deep_sum
- postgresql16Packages.periods
- postgresql16Packages.pg_cron
- postgresql16Packages.pg_ed25519
- postgresql16Packages.pg_net
- postgresql16Packages.pg_partman
- postgresql16Packages.pg_rational
- postgresql16Packages.pg_relusage
- postgresql16Packages.pg_repack
- postgresql16Packages.pg_safeupdate
- postgresql16Packages.pg_similarity
- postgresql16Packages.pg_topn
- postgresql16Packages.pgjwt
- postgresql16Packages.pgroonga
- postgresql16Packages.pgrouting
- postgresql16Packages.pgsql-http
- postgresql16Packages.pgtap
- postgresql16Packages.pgvector
- postgresql16Packages.plpgsql_check
- postgresql16Packages.plr
- postgresql16Packages.postgis
- postgresql16Packages.postgis.doc
- postgresql16Packages.repmgr
- postgresql16Packages.rum
- postgresql16Packages.smlar
- postgresql16Packages.tsearch_extras
- postgresql16Packages.wal2json
- postgresql_16
- postgresql_16.debug
- postgresql_16.doc
- postgresql_16.lib
- postgresql_16.man
- postgresql_16_jit
- postgresql_16_jit.debug
- postgresql_16_jit.doc
- postgresql_16_jit.lib
- postgresql_16_jit.man
