From: "alper" <alper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jenkins package does not help me run jenkins
Date: Wed, 02 Aug 2023 12:54:48 +0000
Message-ID: <246780.c1662162044@nixpkgs.nixlore.dev>
In-Reply-To: <246780@nixpkgs.nixlore.dev>
References: <246780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246780#issuecomment-1662162044
X-GitHub-Login: alper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Homebrew prints a helpful command that can be run:

```
Or, if you don't want/need a background service you can just run:
  /opt/homebrew/opt/jenkins/bin/jenkins --httpListenAddress=127.0.0.1 --httpPort=8080
```
