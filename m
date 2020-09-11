From: "prehonor" <prehonor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_steam_not_launch=EF=BC=81?=
Date: Fri, 11 Sep 2020 03:05:03 +0000
Message-ID: <97665.c690845482@nixpkgs.nixlore.dev>
In-Reply-To: <97665@nixpkgs.nixlore.dev>
References: <97665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97665#issuecomment-690845482
X-GitHub-Login: prehonor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, this looks like it failed to update, did it have internet access at the time?
> 
> ```
> [2020-09-10 22:45:18] Error: Download failed: http error 0
> [2020-09-10 22:45:18] Error: Steam needs to be online to update. Please confirm your network connection and try again.
> ```
> 
> steam launches fine on master and 20.03 for me
After I commnet these lines of proxy below and then relogin my Linux Account in ，steam works fine！Thank you。
![image](https://user-images.githubusercontent.com/10784632/92849763-43af9c80-f41e-11ea-9baf-85565ade912a.png)
