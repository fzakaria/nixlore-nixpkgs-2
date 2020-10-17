From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.google_resumable_media: 1.0.0 -> 1.1.0
Date: Sat, 17 Oct 2020 18:31:32 +0000
Message-ID: <100579.r511006290@nixpkgs.nixlore.dev>
In-Reply-To: <100579@nixpkgs.nixlore.dev>
References: <100579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100579#pullrequestreview-511006290
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/100579
2 packages failed to build:
python37Packages.google_cloud_bigquery python38Packages.google_cloud_bigquery

8 packages built:
dvc-with-remotes python27Packages.google_resumable_media python37Packages.google_cloud_automl python37Packages.google_cloud_storage python37Packages.google_resumable_media python38Packages.google_cloud_automl python38Packages.google_cloud_storage python38Packages.google_resumable_media
```
