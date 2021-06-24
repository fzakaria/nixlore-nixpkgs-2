From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plan9port: 2020-01-08 -> 2021-04-22
Date: Thu, 24 Jun 2021 15:09:57 +0000
Message-ID: <127998.r691881226@nixpkgs.nixlore.dev>
In-Reply-To: <127998@nixpkgs.nixlore.dev>
References: <127998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127998#pullrequestreview-691881226
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Can you add `meta.broken = stdenv.isDarwin;`?
