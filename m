From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] boogie: 2.15.7 -> 3.0.4, move out of `dotnet-packages.nix`
Date: Sat, 16 Sep 2023 13:57:50 +0000
Message-ID: <255378.c1722236099@nixpkgs.nixlore.dev>
In-Reply-To: <255378@nixpkgs.nixlore.dev>
References: <255378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255378#issuecomment-1722236099
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure that the aliases merge like this, I'll test it later

```
       error: Alias dotnetPackages is still in all-packages.nix
```

Looks like you're right
