From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pytest-timeout: 1.3.3 -> 1.4.2
Date: Fri, 11 Sep 2020 00:24:24 +0000
Message-ID: <97697.c690800627@nixpkgs.nixlore.dev>
In-Reply-To: <97697@nixpkgs.nixlore.dev>
References: <97697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97697#issuecomment-690800627
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also, python packages should include the pythonPackages set name:
```
pythonPackages.pytest-timeout: 1.3.3 -> 1.4.2
```
