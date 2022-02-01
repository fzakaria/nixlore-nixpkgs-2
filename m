From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] radicale: 3.1.0 -> 3.1.3
Date: Tue, 01 Feb 2022 10:05:37 +0000
Message-ID: <155742.c1026668586@nixpkgs.nixlore.dev>
In-Reply-To: <155742@nixpkgs.nixlore.dev>
References: <155742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155742#issuecomment-1026668586
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda 
I'm still getting the same test failure for radicale?

```
       > =========================== short test summary info ============================
       > FAILED radicale/tests/test_base.py::TestBaseRequests::test_put_whole_calendar
       > FAILED radicale/tests/test_storage.py::TestMultiFileSystem::test_put_whole_calendar_uids_used_as_file_names
       > ================== 2 failed, 162 passed, 1 skipped in 29.36s ===================

```
