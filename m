From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seaweedfs: add version check to passthru.tests
Date: Sat, 24 Apr 2021 18:47:19 +0000
Message-ID: <119636.c826137021@nixpkgs.nixlore.dev>
In-Reply-To: <119636@nixpkgs.nixlore.dev>
References: <119636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119636#issuecomment-826137021
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does belong in `passthru.tests` as it was discussed earlier (https://github.com/NixOS/nixpkgs/issues/73076). Today i finally documented it (https://github.com/NixOS/nixpkgs/pull/120534)!

I would like to have a general, reusable test for this specific case.
