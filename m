From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] delly: 1.1.6 -> 1.1.7
Date: Fri, 06 Oct 2023 04:18:47 +0000
Message-ID: <259302.r1661090383@nixpkgs.nixlore.dev>
In-Reply-To: <259302@nixpkgs.nixlore.dev>
References: <259302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259302#pullrequestreview-1661090383
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
delly call -g example/ref.fa example/sr.bam > sr.vcf
[2023-Oct-06 06:18:21] delly call -g example/ref.fa example/sr.bam 
[2023-Oct-06 06:18:21] Paired-end and split-read scanning
[2023-Oct-06 06:18:21] Split-read clustering
[2023-Oct-06 06:18:21] Paired-end clustering
[2023-Oct-06 06:18:21] Split-read assembly
[2023-Oct-06 06:18:21] Generate REF and ALT probes
[2023-Oct-06 06:18:21] SV annotation
[2023-Oct-06 06:18:21] Genotyping
[2023-Oct-06 06:18:21] Sample statistics
Sample:sr,ReadSize=150,Median=501,MAD=33,UniqueDiscordantPairs=9
[2023-Oct-06 06:18:21] Done.
```

Reviewed-by: cafkafk <cafkafk@users.noreply.github.com>
