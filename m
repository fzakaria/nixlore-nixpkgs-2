From: "tempergate" <tempergate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFP: Video DownloadHelper Companion App (vdhcoapp)
Date: Sat, 15 Mar 2025 02:22:58 +0000
Message-ID: <112046.c2726129912@nixpkgs.nixlore.dev>
In-Reply-To: <112046@nixpkgs.nixlore.dev>
References: <112046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112046#issuecomment-2726129912
X-GitHub-Login: tempergate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does it work only with Firefox or can it work with forks like Librewolf and Floorp?

it works, 
copy ~/.mozilla/native-messaging-hosts to ~/.librewolf/native-messaging-hosts
and  ~/.var/app/org.mozilla.firefox/.mozilla/native-messaging-hosts to ~/.var/app/.librewolf/native-messaging-hosts
