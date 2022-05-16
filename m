From: "jojosch" <jojosch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot-export-templates: strip export template file
Date: Mon, 16 May 2022 09:05:24 +0000
Message-ID: <170472.r973630048@nixpkgs.nixlore.dev>
In-Reply-To: <170472@nixpkgs.nixlore.dev>
References: <170472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170472#pullrequestreview-973630048
X-GitHub-Login: jojosch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. Tested by building and running `oh-my-git` successfully.

```
Before: /nix/store/blg4dk9s8prqky95x4m9kn0pjv2cvih0-oh-my-git-0.6.4	742.0M
After:  /nix/store/xf1jxnhzkiax2gxr4ixwi0kpwjabxyd0-oh-my-git-0.6.4	215.8M
```

Reviewed-by: jojosch <jojosch@users.noreply.github.com>
