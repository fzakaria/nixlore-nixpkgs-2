From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] faiss: use the redistributable cuda
Date: Sat, 01 Apr 2023 23:35:20 +0000
Message-ID: <168380.c1493171783@nixpkgs.nixlore.dev>
In-Reply-To: <168380@nixpkgs.nixlore.dev>
References: <168380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168380#issuecomment-1493171783
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Failed derivations

pyarrow and autofaiss build fine, just the node being overloaded

- [x] autofaiss
- [x] python3.11-pyarrow-11.0.0.drv (derivation hash: 5bm1pgpy198dzj0kphkynn9fd8xwnilg)
  - https://gist.github.com/SomeoneSerge/a2654a9493f18f8878d25bd509b71a96
- [x] python3.10-pyarrow-11.0.0.drv (derivation hash: ir34lj1izjyf7xmllapb1kgxm6pgfy2f)
  - https://gist.github.com/SomeoneSerge/e97de56a24b2b8ee651cf62aba16e665
- [ ] python3.10-pytorch-metric-learning-2.0.1.drv (derivation hash: x1p10ikj6jcc4vgl6j9alh7l4xm1vpsa)
  - https://gist.github.com/SomeoneSerge/1258afa9833503b4be85046682107117
