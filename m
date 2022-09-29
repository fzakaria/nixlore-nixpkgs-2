From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] schildichat-{desktop,web}: 1.11.4-sc.1 -> 1.11.8-sc.1
Date: Thu, 29 Sep 2022 09:05:34 +0000
Message-ID: <193437.c1261989036@nixpkgs.nixlore.dev>
In-Reply-To: <193437@nixpkgs.nixlore.dev>
References: <193437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193437#issuecomment-1261989036
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI there is a bug in this schildichat release. When using the "bubble" layout, some weirdness appears:
![image](https://user-images.githubusercontent.com/86169957/192990046-7f191f66-20bc-480d-a80f-877853478905.png)
![image](https://user-images.githubusercontent.com/86169957/192990067-5acec113-6dd1-4c0a-8edf-6fb413861627.png)

Workaround is changing to any other layout.
