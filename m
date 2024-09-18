From: "Coosis" <Coosis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ```flutter build ios``` fails
Date: Wed, 18 Sep 2024 12:42:57 +0000
Message-ID: <243448.c2358368220@nixpkgs.nixlore.dev>
In-Reply-To: <243448@nixpkgs.nixlore.dev>
References: <243448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243448#issuecomment-2358368220
X-GitHub-Login: Coosis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just installed flutter from nixpkgs, I also got the
```
Error (Xcode): Target debug_unpack_ios failed: Error: Flutter failed to create a directory at "/nix/store/mm3c19i11vfhkm1kypr1nvd497wan9vc-flutter-3.24.1-unwrapped/bin/cache/artifacts".
```
Is this issue still being worked on? What's happening? Is there a fix other than unpacking flutter tarball yourself and adding mkShellNoCC?
