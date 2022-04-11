From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix SUNDIALS for macOS M1
Date: Mon, 11 Apr 2022 09:47:08 +0000
Message-ID: <166093.c1094830273@nixpkgs.nixlore.dev>
In-Reply-To: <166093@nixpkgs.nixlore.dev>
References: <166093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166093#issuecomment-1094830273
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The octaveFull failure on x86_darwin is unrelated to this update -- it fails because of #167708.
