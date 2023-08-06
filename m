From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildah-unwrapped: 1.31.0 -> 1.31.1
Date: Sun, 06 Aug 2023 23:32:28 +0000
Message-ID: <247531.c1667004312@nixpkgs.nixlore.dev>
In-Reply-To: <247531@nixpkgs.nixlore.dev>
References: <247531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247531#issuecomment-1667004312
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
building '/nix/store/zz4jpzvjvv1b5jivnckh11l99pskap48-buildah-wrapper-1.31.1-test-version.drv'...
Version string '1.31.1' not found!
The output was:
buildah version 1.31.0 (image-spec 1.1.0-rc.3, runtime-spec 1.1.0-rc.3)
error: builder for '/nix/store/zz4jpzvjvv1b5jivnckh11l99pskap48-buildah-wrapper-1.31.1-test-version.drv' failed with exit code 1;
       last 3 log lines:
       > Version string '1.31.1' not found!
       > The output was:
       > buildah version 1.31.0 (image-spec 1.1.0-rc.3, runtime-spec 1.1.0-rc.3)
       For full logs, run 'nix log /nix/store/zz4jpzvjvv1b5jivnckh11l99pskap48-buildah-wrapper-1.31.1-test-version.drv'.
```
