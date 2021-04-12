From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] burpsuite: 2020.1 -> 2021.2.1
Date: Mon, 12 Apr 2021 02:44:34 +0000
Message-ID: <113340.c817441058@nixpkgs.nixlore.dev>
In-Reply-To: <113340@nixpkgs.nixlore.dev>
References: <113340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113340#issuecomment-817441058
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building hangs forever at:

```
burpsuite.jar> trying https://web.archive.org/web/https://portswigger.net/Burp/Releases/Download?productId=100&version=2021.2.1&type=Jar
burpsuite.jar>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
burpsuite.jar>                                  Dload  Upload   Total   Spent    Left  Speed
burpsuite.jar>   0     0    0     0    0     0      0      0 --:--:--  0:00:01 --:--:--     0
error: interrupted by the user
```
