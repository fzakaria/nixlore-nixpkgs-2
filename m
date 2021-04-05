From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.freebox-api: 0.0.9 -> 0.0.10
Date: Mon, 05 Apr 2021 13:58:35 +0000
Message-ID: <118182.c813407002@nixpkgs.nixlore.dev>
In-Reply-To: <118182@nixpkgs.nixlore.dev>
References: <118182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118182#issuecomment-813407002
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test failure on x86_64 is unrelated (prometheus humidity sensor test).

Aarch64 test is new, but also unrelated …

> FAILED tests/components/stream/test_hls.py::test_stream_keepalive[pyloop] - A...
