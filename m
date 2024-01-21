From: "cbourjau" <cbourjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onnxruntime: 1.15.1 -> 1.16.3
Date: Sun, 21 Jan 2024 00:12:19 +0000
Message-ID: <258392.c1902456178@nixpkgs.nixlore.dev>
In-Reply-To: <258392@nixpkgs.nixlore.dev>
References: <258392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258392#issuecomment-1902456178
X-GitHub-Login: cbourjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The gtest update was not necessary. I removed that part. But it is good to know that it will also work with 1.14. Once the nixpkgs version is up-to-date ([PR](https://github.com/NixOS/nixpkgs/pull/282245)) we can use that instead.
