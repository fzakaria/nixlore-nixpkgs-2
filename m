From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: remove patch which is in source code
Date: Sun, 21 Nov 2021 17:39:31 +0000
Message-ID: <146844.c974861814@nixpkgs.nixlore.dev>
In-Reply-To: <146844@nixpkgs.nixlore.dev>
References: <146844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146844#issuecomment-974861814
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, you should rename the issue title to include `xmoto` and should ping the package maintainers. 

Also, notice that although the master branch of xmoto includes the commit, the 0.6.1 release doesn't (https://github.com/xmoto/xmoto/tree/0.6.1). So, the patch is still necessary as long as we stay on the 0.6.1 release
