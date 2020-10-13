From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudatext: 1.111.0 -> 1.115.0
Date: Tue, 13 Oct 2020 18:05:48 +0000
Message-ID: <99931.c707915874@nixpkgs.nixlore.dev>
In-Reply-To: <99931@nixpkgs.nixlore.dev>
References: <99931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99931#issuecomment-707915874
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It generally works. When i open `cudatext` it looks like this.

![Screenshot from 2020-10-13 20-02-05](https://user-images.githubusercontent.com/91113/95898400-4429b300-0d8f-11eb-97f2-84326da9f6ab.png)

I can't open `cudatext-gtk`.

```
[nix-shell:~/.cache/nixpkgs-review/pr-99931]$ cudatext-gtk
cudatext-gtk: command not found
```
