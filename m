From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_5: 5.4.0->5.4.1
Date: Thu, 27 Apr 2023 01:08:54 +0000
Message-ID: <227432.r1403033849@nixpkgs.nixlore.dev>
In-Reply-To: <227432@nixpkgs.nixlore.dev>
References: <227432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227432#pullrequestreview-1403033849
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Back to you to fix the `-j` handling. Also change it to `--jobs` so it's easier to find in bazel code / documentation.
