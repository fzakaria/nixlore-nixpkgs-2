From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thrift: 0.18.0 -> 0.18.1
Date: Sun, 06 Aug 2023 13:52:38 +0000
Message-ID: <242232.c1666867964@nixpkgs.nixlore.dev>
In-Reply-To: <242232@nixpkgs.nixlore.dev>
References: <242232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242232#issuecomment-1666867964
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a consistent test failure when running locally
```
98% tests passed, 1 tests failed out of 51

Total Test time (real) = 293.70 sec

The following tests FAILED:
         19 - TServerIntegrationTest (Failed)
```
(x86_64-linux)
