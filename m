From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.google-resumable-media: 2.5.0 -> 2.6.0
Date: Sat, 09 Sep 2023 05:33:39 +0000
Message-ID: <254100.c1712422590@nixpkgs.nixlore.dev>
In-Reply-To: <254100@nixpkgs.nixlore.dev>
References: <254100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254100#issuecomment-1712422590
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 254100` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  14 packages marked as broken and skipped:

- python310Packages.dalle-mini
- python310Packages.dalle-mini.dist
- python310Packages.dbt-bigquery
- python310Packages.dbt-bigquery.dist
- python310Packages.google-cloud-bigquery
- python310Packages.google-cloud-bigquery.dist
- python311Packages.dalle-mini
- python311Packages.dalle-mini.dist
- python311Packages.dbt-bigquery
- python311Packages.dbt-bigquery.dist
- python311Packages.google-cloud-bigquery
- python311Packages.google-cloud-bigquery.dist
- tts
- tts.dist

  4 packages failed to build:

- python310Packages.textnets
- python310Packages.textnets.dist
- python311Packages.textnets
- python311Packages.textnets.dist

  125 packages built:

- barman
- barman.dist
- baserow
- baserow.dist
- browsr
- browsr.dist
- dvc-with-remotes
- dvc-with-remotes.dist
- mycli
- mycli.dist
- openai-full
- openai-full.dist
- pentestgpt
- pentestgpt.dist
- python310Packages.django-storages
- python310Packages.django-storages.dist
- python310Packages.duckdb
- python310Packages.duckdb-engine
- python310Packages.duckdb-engine.dist
- python310Packages.duckdb.dist
- python310Packages.dvc-gs
- python310Packages.dvc-gs.dist
- python310Packages.fastai
- python310Packages.fastai.dist
- python310Packages.filedepot
- python310Packages.filedepot.dist
- python310Packages.fuzzytm
- python310Packages.fuzzytm.dist
- python310Packages.gcsfs
- python310Packages.gcsfs.dist
- python310Packages.gensim
- python310Packages.gensim.dist
- python310Packages.google-cloud-automl
- python310Packages.google-cloud-automl.dist
- python310Packages.google-cloud-storage
- python310Packages.google-cloud-storage.dist
- python310Packages.google-resumable-media
- python310Packages.google-resumable-media.dist
- python310Packages.gradio
- python310Packages.gradio.dist
- python310Packages.ibis-framework
- python310Packages.ibis-framework.dist
- python310Packages.k-diffusion
- python310Packages.k-diffusion.dist
- python310Packages.langchain
- python310Packages.langchain.dist
- python310Packages.pathy
- python310Packages.pathy.dist
- python310Packages.ray
- python310Packages.ray.dist
- python310Packages.skrl
- python310Packages.skrl.dist
- python310Packages.smart-open
- python310Packages.smart-open.dist
- python310Packages.spacy
- python310Packages.spacy-loggers
- python310Packages.spacy-loggers.dist
- python310Packages.spacy-lookups-data
- python310Packages.spacy-lookups-data.dist
- python310Packages.spacy-transformers
- python310Packages.spacy-transformers.dist
- python310Packages.spacy.dist
- python310Packages.sqlglot
- python310Packages.sqlglot.dist
- python310Packages.textacy
- python310Packages.textacy.dist
- python310Packages.wandb
- python310Packages.wandb.dist
- python311Packages.django-storages
- python311Packages.django-storages.dist
- python311Packages.duckdb
- python311Packages.duckdb-engine
- python311Packages.duckdb-engine.dist
- python311Packages.duckdb.dist
- python311Packages.dvc-gs
- python311Packages.dvc-gs.dist
- python311Packages.fastai
- python311Packages.fastai.dist
- python311Packages.filedepot
- python311Packages.filedepot.dist
- python311Packages.fuzzytm
- python311Packages.fuzzytm.dist
- python311Packages.gcsfs
- python311Packages.gcsfs.dist
- python311Packages.gensim
- python311Packages.gensim.dist
- python311Packages.google-cloud-automl
- python311Packages.google-cloud-automl.dist
- python311Packages.google-cloud-storage
- python311Packages.google-cloud-storage.dist
- python311Packages.google-resumable-media
- python311Packages.google-resumable-media.dist
- python311Packages.gradio
- python311Packages.gradio.dist
- python311Packages.ibis-framework
- python311Packages.ibis-framework.dist
- python311Packages.k-diffusion
- python311Packages.k-diffusion.dist
- python311Packages.pathy
- python311Packages.pathy.dist
- python311Packages.ray
- python311Packages.ray.dist
- python311Packages.skrl
- python311Packages.skrl.dist
- python311Packages.smart-open
- python311Packages.smart-open.dist
- python311Packages.spacy
- python311Packages.spacy-loggers
- python311Packages.spacy-loggers.dist
- python311Packages.spacy-lookups-data
- python311Packages.spacy-lookups-data.dist
- python311Packages.spacy-transformers
- python311Packages.spacy-transformers.dist
- python311Packages.spacy.dist
- python311Packages.sqlglot
- python311Packages.sqlglot.dist
- python311Packages.textacy
- python311Packages.textacy.dist
- python311Packages.wandb
- python311Packages.wandb.dist
- snakemake
- snakemake.dist
- tandoor-recipes
- wal_e
- wal_e.dist

textnets is already broken.
