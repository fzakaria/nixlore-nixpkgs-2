From: "NickHu" <NickHu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-lldb: 1.6.10 -> 1.7.4
Date: Wed, 14 Sep 2022 10:49:05 +0000
Message-ID: <191133.c1246586965@nixpkgs.nixlore.dev>
In-Reply-To: <191133@nixpkgs.nixlore.dev>
References: <191133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191133#issuecomment-1246586965
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed the build, and have verified that the output of `lldb --version` is

```
lldb version 14.0.6
  rust-enabled
```

Should be ready for review now.
