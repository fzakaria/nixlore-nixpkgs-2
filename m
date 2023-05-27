From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metabase: 0.46.2 -> 0.46.4
Date: Sat, 27 May 2023 16:44:10 +0000
Message-ID: <234399.c1565590020@nixpkgs.nixlore.dev>
In-Reply-To: <234399@nixpkgs.nixlore.dev>
References: <234399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234399#issuecomment-1565590020
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure why it succeeded for me :thinking: 

```
$ nix-build -A metabase.passthru.tests
/nix/store/5is0ncvbl4zc96xqlykgd88p8n4yz4fx-vm-test-run-metabase
```

Anyway, I rebased the patch since a fix has been merged.
