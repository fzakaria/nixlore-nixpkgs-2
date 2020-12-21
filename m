From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] steamPackages.steam: 1.0.0.61 -> 1.0.0.68
Date: Mon, 21 Dec 2020 01:00:38 +0000
Message-ID: <107295.r556081895@nixpkgs.nixlore.dev>
In-Reply-To: <107295@nixpkgs.nixlore.dev>
References: <107295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107295#pullrequestreview-556081895
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Among us ✔️  (upgraded to Proton 5.0-10)
Stellaris ✔️ 

On every start of Steam I now get 🤔 

```
cp: cannot create regular file '/home/hexa/.local/share/Steam/bootstrap.tar.xz': Permission denied
```

After deleting it steam starts okay.

```
.r--r--r--  2.9M hexa 21 Dez  1:55  .local/share/Steam/bootstrap.tar.xz
```
