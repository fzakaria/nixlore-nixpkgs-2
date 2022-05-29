From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bpftrace: Avoid manual page conflicts with bcc
Date: Sun, 29 May 2022 18:07:50 +0000
Message-ID: <174654.c1140498086@nixpkgs.nixlore.dev>
In-Reply-To: <174654@nixpkgs.nixlore.dev>
References: <174654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174654#issuecomment-1140498086
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream merged the rename.
I've rebased and moved the temporary hook right below the package version
with a note to remove this on the next update.
