From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.google-resumable-media: 2.2.0 -> 2.2.1
Date: Thu, 10 Feb 2022 18:54:09 +0000
Message-ID: <158971.r879306344@nixpkgs.nixlore.dev>
In-Reply-To: <158971@nixpkgs.nixlore.dev>
References: <158971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158971#pullrequestreview-879306344
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/158971

6 packages failed to build:
dvc-with-remotes python310Packages.spacy python310Packages.textacy python39Packages.spacy python39Packages.spacy-transformers python39Packages.textacy

17 packages built:
python310Packages.gcsfs python310Packages.gensim python310Packages.google-cloud-automl python310Packages.google-cloud-bigquery python310Packages.google-cloud-storage python310Packages.google-resumable-media python310Packages.pathy python310Packages.smart-open python39Packages.gcsfs python39Packages.gensim python39Packages.google-cloud-automl python39Packages.google-cloud-bigquery python39Packages.google-cloud-storage python39Packages.google-resumable-media python39Packages.pathy python39Packages.smart-open snakemake
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
