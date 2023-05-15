From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mjolnir: 1.5.0 -> 1.6.4
Date: Mon, 15 May 2023 09:55:51 +0000
Message-ID: <231880.c1547543235@nixpkgs.nixlore.dev>
In-Reply-To: <231880@nixpkgs.nixlore.dev>
References: <231880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231880#issuecomment-1547543235
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And it fails to launch:
```
/nix/store/m8nh9z6xg6ny7pcl9z1g0v6ayf2szpwc-node-dependencies-mjolnir-1.6.3/lib/node_modules/@matrix-org/matrix-sdk-crypto-nodejs/index.js:250
    throw loadError
    ^

Error: Cannot find module '@matrix-org/matrix-sdk-crypto-nodejs-linux-x64-gnu'
```
