From: "s1341" <s1341@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: aiohttp build is flaky
Date: Wed, 03 May 2023 15:47:54 +0000
Message-ID: <212625.c1533279584@nixpkgs.nixlore.dev>
In-Reply-To: <212625@nixpkgs.nixlore.dev>
References: <212625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212625#issuecomment-1533279584
X-GitHub-Login: s1341
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
ERROR test_web_sendfile_functional.py::test_static_file_if_none_match[no_sendfile-pyloop-additional_etags0-Fri, 31 Dec 9999 23:59:59 GMT] - pytest.PytestUnraisableExceptionWarning: Exception ignored in: <coroutine o...
ERROR test_web_sendfile_functional.py::test_static_file_if_match_custom_tags[sendfile-pyloop-etags0-200-] - pytest.PytestUnraisableExceptionWarning: Exception ignored in: <coroutine o...
ERROR test_web_sendfile_functional.py::test_static_file_if_none_match[sendfile-pyloop-additional_etags1-] - pytest.PytestUnraisableExceptionWarning: Exception ignored in: <coroutine o...
ERROR test_web_sendfile_functional.py::test_static_file_if_unmodified_since_past_with_range[no_sendfile-pyloop] - pytest.PytestUnraisableExceptionWarning: Exception ignored in: <coroutine o...
ERROR test_web_sendfile_functional.py::test_static_file_if_modified_since[no_sendfile-pyloop] - pytest.PytestUnraisableExceptionWarning: Exception ignored in: <coroutine o...
```
