From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot `import lldb` in lldb anymore
Date: Wed, 02 Jun 2021 17:56:58 +0000
Message-ID: <125183.c853262100@nixpkgs.nixlore.dev>
In-Reply-To: <125183@nixpkgs.nixlore.dev>
References: <125183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125183#issuecomment-853262100
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@12Boti
> A solution might be to move the python library to lldb.lib too.

If so, how can `lldb` binary find the python library? Does it internally links to `lldb.lib`?
