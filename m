From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cocoapods: add meta.mainProgram
Date: Tue, 29 Mar 2022 02:08:31 +0000
Message-ID: <166170.c1081325034@nixpkgs.nixlore.dev>
In-Reply-To: <166170@nixpkgs.nixlore.dev>
References: <166170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166170#issuecomment-1081325034
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
~/C/nixpkgs on cocoapods-mainProgram 
❯ nix run .#cocoapods -- --version
[DEPRECATED] This Gemfile does not include an explicit global source. Not using an explicit global source may result in a different lockfile being generated depending on the gems you have installed locally before bundler is run. Instead, define a global source in your Gemfile like this: source "https://rubygems.org".
1.11.0
```
