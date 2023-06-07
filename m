From: "hellwolf" <hellwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: insync does not start
Date: Wed, 07 Jun 2023 11:31:13 +0000
Message-ID: <236365.c1580597878@nixpkgs.nixlore.dev>
In-Reply-To: <236365@nixpkgs.nixlore.dev>
References: <236365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236365#issuecomment-1580597878
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thanks for the report!

Could you provide some more information by running this:

```
$ insync start --no-daemon --debug 0
```
