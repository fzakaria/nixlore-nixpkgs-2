From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] patool: fix the non-use of hard-coded binary
Date: Sat, 20 Nov 2021 16:53:38 +0000
Message-ID: <145130.c974678286@nixpkgs.nixlore.dev>
In-Reply-To: <145130@nixpkgs.nixlore.dev>
References: <145130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145130#issuecomment-974678286
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patool should have used the binary in your PATH. You can check this by running `patool formats`.
