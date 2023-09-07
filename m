From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch: migrate to CUDA redist from CUDA Toolkit
Date: Thu, 07 Sep 2023 17:11:34 +0000
Message-ID: <249259.c1710510870@nixpkgs.nixlore.dev>
In-Reply-To: <249259@nixpkgs.nixlore.dev>
References: <249259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249259#issuecomment-1710510870
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re kineto: does `CUPTI_INCLUDE_DIR` not work?

https://github.com/pytorch/kineto/blob/6da7e1799e387d3ed3b003f013c05f377227042c/libkineto/CMakeLists.txt#L135-L137
