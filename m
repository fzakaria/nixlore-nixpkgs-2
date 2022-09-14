From: "Sepero" <Sepero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: iotop: CONFIG_TASK_DELAY_ACCT not enabled in kernel
Date: Wed, 14 Sep 2022 07:10:14 +0000
Message-ID: <160361.c1246340202@nixpkgs.nixlore.dev>
In-Reply-To: <160361@nixpkgs.nixlore.dev>
References: <160361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160361#issuecomment-1246340202
X-GitHub-Login: Sepero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also experiencing this issue. Running iotop-c seems to very more accurately describe the problem.
`task_delayacct is OFF`
![Screenshot_20220914-140511](https://user-images.githubusercontent.com/1575546/190085353-fb924ad5-5e1e-42ab-a394-cfdf4d04e674.jpg)
