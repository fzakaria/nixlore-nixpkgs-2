From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.tenacity: 6.0.0 -> 6.2.0
Date: Wed, 03 Jun 2020 05:26:51 +0000
Message-ID: <89147.r423227380@nixpkgs.nixlore.dev>
In-Reply-To: <89147@nixpkgs.nixlore.dev>
References: <89147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89147#pullrequestreview-423227380
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/89147
5 packages failed to build:
apache-airflow google-music-scripts python37Packages.google-music python38Packages.apache-airflow python38Packages.google-music

7 packages built:
python27Packages.papermill python27Packages.tenacity python37Packages.papermill python37Packages.tenacity python38Packages.papermill python38Packages.tenacity rapid-photo-downloader
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
