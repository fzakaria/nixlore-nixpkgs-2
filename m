From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.colorlog: 4.6.2 -> 4.7.2
Date: Thu, 14 Jan 2021 16:00:17 +0000
Message-ID: <109371.r568378029@nixpkgs.nixlore.dev>
In-Reply-To: <109371@nixpkgs.nixlore.dev>
References: <109371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109371#pullrequestreview-568378029
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/109371

3 packages marked as broken and skipped:
python37Packages.optuna python38Packages.optuna python39Packages.abodepy

1 package failed to build:
tts

24 packages built:
apache-airflow cot errbot esphome python37Packages.abodepy python37Packages.clldutils python37Packages.colorlog python37Packages.cot python37Packages.dask-gateway-server python37Packages.phonemizer python37Packages.segments python38Packages.abodepy python38Packages.clldutils python38Packages.colorlog python38Packages.dask-gateway-server python38Packages.phonemizer python38Packages.segments python39Packages.clldutils python39Packages.colorlog python39Packages.cot python39Packages.dask-gateway-server python39Packages.phonemizer python39Packages.segments rapid-photo-downloader
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
