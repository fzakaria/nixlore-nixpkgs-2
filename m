From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] executor: 23.1 -> 23.2
Date: Mon, 23 Nov 2020 12:16:17 +0000
Message-ID: <104485.c732126189@nixpkgs.nixlore.dev>
In-Reply-To: <104485@nixpkgs.nixlore.dev>
References: <104485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104485#issuecomment-732126189
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests are freezing on darwin with

```
[1/1/14 built] building python3.8-capturer-3.0 (installCheckPhase): capturer/tests.py::CapturerTestCase::test_carriage_return_interpretation PASSED [  7%]
```
