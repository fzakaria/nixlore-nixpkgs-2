From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mpvScripts.{blacklistExtensions, seekTo}: Init at unstable-2022-10-02
Date: Sun, 09 Apr 2023 16:28:23 +0000
Message-ID: <219349.r1376931640@nixpkgs.nixlore.dev>
In-Reply-To: <219349@nixpkgs.nixlore.dev>
References: <219349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219349#pullrequestreview-1376931640
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

>Add nicoo to lib.maintainers

should be `maintainers: add nicoo`

> mpvScripts.seekTo: Init at 2022-10-02
> mpvScripts.seekTo: Remove unnecessary inputs 
> mpvScripts.seekTo: 2022-10-02 → unstable-2022-10-02 

Maybe squash to "mpvScripts.seekTo: init at unstable-2022-10-02", so we don't have too many commits (if you add the generic, that could be a seperate commit though)
