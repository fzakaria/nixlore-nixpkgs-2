From: "12Boti" <12Boti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot `import lldb` in lldb anymore
Date: Wed, 02 Jun 2021 18:19:09 +0000
Message-ID: <125183.c853277624@nixpkgs.nixlore.dev>
In-Reply-To: <125183@nixpkgs.nixlore.dev>
References: <125183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125183#issuecomment-853277624
X-GitHub-Login: 12Boti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should be possible to move the python lib to `lldb.lib` and tell `lldb` to look for it there, but I'm not sure how to do that.
