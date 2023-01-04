From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bupstash, httm, rustpython: unbreak on x86_64-darwin
Date: Wed, 04 Jan 2023 18:49:40 +0000
Message-ID: <209065.r1236335415@nixpkgs.nixlore.dev>
In-Reply-To: <209065@nixpkgs.nixlore.dev>
References: <209065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209065#pullrequestreview-1236335415
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested ACK (builds and runs on both x86_64-darwin and aarch64-darwin).

I think the selected approach is the best way how to fix Rust stuff on x86_64-darwin.

Reviewed-by: prusnak <prusnak@users.noreply.github.com>
