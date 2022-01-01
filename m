From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.asyncio-dgram: 2.1.1 -> 2.1.1
Date: Sat, 01 Jan 2022 15:28:37 +0000
Message-ID: <153060.c1003574107@nixpkgs.nixlore.dev>
In-Reply-To: <153060@nixpkgs.nixlore.dev>
References: <153060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153060#issuecomment-1003574107
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Home Assistant failure is unrelated:

```bash
       > =========================== short test summary info ============================
       > FAILED tests/helpers/test_httpx_client.py::test_warning_close_session_integration[pyloop]
       > FAILED tests/helpers/test_httpx_client.py::test_warning_close_session_custom[pyloop]
       > = 2 failed, 14984 passed, 11 skipped, 3 xfailed, 372 warnings in 4279.97s (1:11:19) =
```
