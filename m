From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PAM authentication for nginx not working on NixOS
Date: Fri, 26 Mar 2021 12:32:30 +0000
Message-ID: <117578.c808179849@nixpkgs.nixlore.dev>
In-Reply-To: <117578@nixpkgs.nixlore.dev>
References: <117578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117578#issuecomment-808179849
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! So, there's no way to have PAM authentication with nginx without disabling those security hardening options? If there is, that'd be great. In any case, PAM option for nginx service in NixOS would be nice. I could make a PR about it if I just know what's the preferred way of doing it. Not sure my workaround was the best option.
