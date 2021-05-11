From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: scikit: random segmentation faults in hydra (
Date: Tue, 11 May 2021 07:28:20 +0000
Message-ID: <121988.c837986206@nixpkgs.nixlore.dev>
In-Reply-To: <121988@nixpkgs.nixlore.dev>
References: <121988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121988#issuecomment-837986206
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to be the same problem https://github.com/scikit-learn/scikit-learn/issues/17582.

>  @TomDLT wrote: May be related to misaligned arrays in joblib https://github.com/joblib/joblib/issues/563
