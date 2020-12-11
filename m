From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam can't run Cyberpunk 2077 via Proton 5.13 (even though it should)
Date: Fri, 11 Dec 2020 10:00:48 +0000
Message-ID: <106571.c743098709@nixpkgs.nixlore.dev>
In-Reply-To: <106571@nixpkgs.nixlore.dev>
References: <106571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106571#issuecomment-743098709
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switching to an older Proton version is not applicable for Cyberpunk unfortunately.
The previous available version in Steam is 5.0 where the launcher (QtWebkit btw) crashes because it cannot find an OpenGL driver:
![image](https://user-images.githubusercontent.com/4971975/101889728-0d5df680-3ba0-11eb-9b1c-5f0fa283c66b.png)
