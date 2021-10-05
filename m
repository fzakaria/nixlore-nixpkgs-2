From: "arkivm" <arkivm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sgx-sdk: init at 2.14
Date: Tue, 05 Oct 2021 02:42:25 +0000
Message-ID: <126990.c934011091@nixpkgs.nixlore.dev>
In-Reply-To: <126990@nixpkgs.nixlore.dev>
References: <126990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126990#issuecomment-934011091
X-GitHub-Login: arkivm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sbellem @arcz It is working for me.  I had to add `sbellem` to the maintainers locally. Other than that, ~everything~ (edit: the generated outputs) lgtm.

```
 ls ./result/sgxsdk/
bin  buildenv.mk  environment  include  lib64  licenses  pkgconfig  SampleCode  sdk_libs  uninstall.sh
```
