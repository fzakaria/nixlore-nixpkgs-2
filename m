From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud-client 3.0.3 crashes
Date: Fri, 20 Nov 2020 13:58:15 +0000
Message-ID: <103680.c731185541@nixpkgs.nixlore.dev>
In-Reply-To: <103680@nixpkgs.nixlore.dev>
References: <103680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103680#issuecomment-731185541
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have: 

```
$ ls /nix/store/*nextcloud-client-3.0.3/bin/nextcloud
/nix/store/4zp0f109q5z515nfah3nskkfk901i8rn-nextcloud-client-3.0.3/bin/nextcloud  /nix/store/cgbzjarf3z4b8yq35mv25qbcki51kfdl-nextcloud-client-3.0.3/bin/nextcloud
```
So probably exactly the same executables. But I didn't observe any segfaults since a few days. Weird.
