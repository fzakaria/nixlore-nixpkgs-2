From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perf: remove trace binary
Date: Thu, 03 Nov 2022 23:19:33 +0000
Message-ID: <199158.r1167773617@nixpkgs.nixlore.dev>
In-Reply-To: <199158@nixpkgs.nixlore.dev>
References: <199158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199158#pullrequestreview-1167773617
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Additionally, since `trace` is not wrapped like `perf`, it wouldn't probably work anyway.

Reviewed-by: fpletz <fpletz@users.noreply.github.com>
