From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nano: 5.6.1 -> 5.7
Date: Thu, 29 Apr 2021 18:27:36 +0000
Message-ID: <121158.c829489512@nixpkgs.nixlore.dev>
In-Reply-To: <121158@nixpkgs.nixlore.dev>
References: <121158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121158#issuecomment-829489512
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> See pkgs/development/python-modules/black/default.nix for release
> announcement.

Wrong paste? [Here's the real announce:](https://lists.gnu.org/archive/html/info-gnu/2021-04/msg00013.html)

```
• The output of --constantshow (without --minibar) is more stable.
• When opening multiple buffers and there is an error message, this
  message is shown again upon first switch to the relevant buffer.
• The position and size of the indicator now follow actual lines,
  instead of visual lines when in softwrap mode, meaning that the
  size of the indicator can change when scrolling in softwrap mode.
```
