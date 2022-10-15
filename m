From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] re2: switch to CMake
Date: Sat, 15 Oct 2022 15:15:47 +0000
Message-ID: <196123.c1279764863@nixpkgs.nixlore.dev>
In-Reply-To: <196123@nixpkgs.nixlore.dev>
References: <196123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196123#issuecomment-1279764863
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build on macos 10.15:

```
fixing cmake files...
mkdir: cannot create directory 'build': File exists
```
