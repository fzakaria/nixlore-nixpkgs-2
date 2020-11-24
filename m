From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `perf top` segfaults on start in perf_event__synthesize_bpf_events
Date: Tue, 24 Nov 2020 15:27:38 +0000
Message-ID: <104559.c733047932@nixpkgs.nixlore.dev>
In-Reply-To: <104559@nixpkgs.nixlore.dev>
References: <104559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104559#issuecomment-733047932
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, `perf top` works fine on newest unstable with the normal kernel `linuxPackages_latest` (kernel 5.9.9).
