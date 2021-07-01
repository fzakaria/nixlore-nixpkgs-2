From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle: 7.0 -> 7.1
Date: Thu, 01 Jul 2021 17:47:17 +0000
Message-ID: <128882.c872436021@nixpkgs.nixlore.dev>
In-Reply-To: <128882@nixpkgs.nixlore.dev>
References: <128882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128882#issuecomment-872436021
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 128882` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- gscan2pdf
- impressive

  1 package failed to build:

- scenic-view

  3 packages built:

- gradle (gradle_7)
- jadx
- pdftk

Looks good to me on darwin.

@liff: Just out of curiosity: How do you find the correct `nativeVersion` and what is its purpose?
