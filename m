From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] react-native-debugger: 0.9.10 -> 0.11.4
Date: Thu, 17 Sep 2020 08:14:03 +0000
Message-ID: <98129.c694074247@nixpkgs.nixlore.dev>
In-Reply-To: <98129@nixpkgs.nixlore.dev>
References: <98129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98129#issuecomment-694074247
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@demyanrogozhin while you're at it, could you also fix the error thrown at startup?

```
(React Native Debugger:8639): Pango-ERROR **: 10:13:19.324: Harfbuzz version too old (1.4.2)

[1]    8639 trace trap (core dumped)  ./result/bin/React\ Native\ Debugger

```
