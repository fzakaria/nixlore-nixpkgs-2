From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nss_latest: 3.87 -> 3.88.1
Date: Fri, 10 Feb 2023 16:43:33 +0000
Message-ID: <215553.c1426068657@nixpkgs.nixlore.dev>
In-Reply-To: <215553@nixpkgs.nixlore.dev>
References: <215553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215553#issuecomment-1426068657
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nss> Moving /nix/store/5479nx2231c0zaw5qg3lykybzfvhc4lw-nss-3.88.1/bin to /nix/store/x7k07lkjckfbwdccs2cvm9gsik4pnsdd-nss-3.88.1-tools/bin
nss> rmdir: failed to remove '/nix/store/5479nx2231c0zaw5qg3lykybzfvhc4lw-nss-3.88.1': Directory not empty
nss> Moving /nix/store/x7k07lkjckfbwdccs2cvm9gsik4pnsdd-nss-3.88.1-tools/bin/nss-config to /nix/store/r9z6mlxprw28cc1cnw1wrpgf1xvcq84v-nss-3.88.1-dev/bin/nss-config
nss> rmdir: failed to remove '/nix/store/x7k07lkjckfbwdccs2cvm9gsik4pnsdd-nss-3.88.1-tools/bin': Directory not empty
```

Are these new?
