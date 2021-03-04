From: "babariviere" <babariviere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flutter: 1.22.4 -> 1.22.5/1.22.6
Date: Thu, 04 Mar 2021 08:52:57 +0000
Message-ID: <111620.c790445179@nixpkgs.nixlore.dev>
In-Reply-To: <111620@nixpkgs.nixlore.dev>
References: <111620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111620#issuecomment-790445179
X-GitHub-Login: babariviere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the late reply, I have tried with `buildFHSUserEnv` and it has some issues with the client certificates. Also, it will prompt you to download new versions and if I remember correctly, it will try to modify itself by downloading external dependencies.

Otherwise, I think it's a great idea but it will take some time to make it work.
