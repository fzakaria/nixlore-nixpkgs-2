From: "shyim" <shyim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mysql-shell does not start and exits with SIGKILL
Date: Fri, 10 Feb 2023 09:59:00 +0000
Message-ID: <215652.c1425543110@nixpkgs.nixlore.dev>
In-Reply-To: <215652@nixpkgs.nixlore.dev>
References: <215652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215652#issuecomment-1425543110
X-GitHub-Login: shyim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also seems like so
```
mysqlsh --sql
Killed: 9
```

On Linux it works, seems a macOS only issue 🙈
