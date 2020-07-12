From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sentencepiece: 0.1.91 -> 0.1.92
Date: Sun, 12 Jul 2020 13:15:44 +0000
Message-ID: <93000.r446877650@nixpkgs.nixlore.dev>
In-Reply-To: <93000@nixpkgs.nixlore.dev>
References: <93000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93000#pullrequestreview-446877650
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This should not be merged, this version is known to cause segfaults:

https://github.com/huggingface/transformers/pull/5418
