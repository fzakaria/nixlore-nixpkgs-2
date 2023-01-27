From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: meld: shows "empty folder" for non-empty folders
Date: Fri, 27 Jan 2023 08:33:38 +0000
Message-ID: <206066.c1406177461@nixpkgs.nixlore.dev>
In-Reply-To: <206066@nixpkgs.nixlore.dev>
References: <206066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206066#issuecomment-1406177461
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On NixOS unstable (meld 3.22.0), I don't see a "Menu → View → File Status" option, but there is a "File Status" at the top level.

I'm not sure if it was fixed in the mean time, or that I was just confused whether the checkboxes in the "File Filters" mean "Show these kinds of files" or "Hide these kinds of files". In any case, when I enable the checkbox for the "Modified" File Filter meld now correctly shows the differences in the reproducer above. I like to think I tried that when I opened this issue, but I'm not *entirely* sure.

Closing as fixed (or perhaps never an issue, sorry about the noise in that case ;) ).
