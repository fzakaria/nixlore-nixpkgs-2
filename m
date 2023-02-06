From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium maintenance
Date: Mon, 06 Feb 2023 22:18:38 +0000
Message-ID: <213862.c1419856183@nixpkgs.nixlore.dev>
In-Reply-To: <213862@nixpkgs.nixlore.dev>
References: <213862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213862#issuecomment-1419856183
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build and VM test both pass now :)

```
/nix/store/wk63f6dl3f4v920smlawj5fw9p6mx9qr-chromium-beta-110.0.5481.52
/nix/store/33f1i1pvha1dmhrsy9bvw65dlsdvg51q-vm-test-run-chromium-beta
```

I also just start a build of M111 / chromeDev to see if there's more work left (which would be a good challenge for new/additional maintainers as there's enough time to fix those issues - unlike M110 which will be released tomorrow).
