From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: use http 1.1 in "recommended" proxySettings
Date: Sun, 04 Apr 2021 12:43:14 +0000
Message-ID: <118445.c813026697@nixpkgs.nixlore.dev>
In-Reply-To: <118445@nixpkgs.nixlore.dev>
References: <118445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118445#issuecomment-813026697
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I figured that `nginx` used http 2 for almost everything where it can so when I saw this I became curious. I found this post, just in case anyone else was interested in the topic and didn't already know the implications: https://stackoverflow.com/questions/36471077/what-does-http-2-mean-for-a-reverse-proxy-server
