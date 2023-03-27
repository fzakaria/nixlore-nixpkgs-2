From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Confusion about Lebanon DST change in tzdata-2023b
Date: Mon, 27 Mar 2023 12:42:27 +0000
Message-ID: <223323.c1485057568@nixpkgs.nixlore.dev>
In-Reply-To: <223323@nixpkgs.nixlore.dev>
References: <223323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223323#issuecomment-1485057568
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Feel free to open a revert referencing the email linked above.
I tried to push one to a branch, but github seems to be having some issues rn:
```
Enumerating objects: 13, done.
Counting objects: 100% (13/13), done.
Delta compression using up to 12 threads
Compressing objects: 100% (7/7), done.
Writing objects: 100% (7/7), 724 bytes | 724.00 KiB/s, done.
Total 7 (delta 6), reused 1 (delta 0), pack-reused 0
remote: Resolving deltas: 100% (6/6), completed with 6 local objects.
remote: fatal error in commit_refs
To github.com:helsinki-systems/nixpkgs.git
 ! [remote rejected]         dwn/tzdata -> dwn/tzdata (failure)
error: failed to push some refs to 'github.com:helsinki-systems/nixpkgs.git'
