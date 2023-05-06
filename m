From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doxygen: enable sqlite3 output
Date: Sat, 06 May 2023 01:53:02 +0000
Message-ID: <227485.c1536976551@nixpkgs.nixlore.dev>
In-Reply-To: <227485@nixpkgs.nixlore.dev>
References: <227485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227485#issuecomment-1536976551
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 Hmm. First staging target for me. Took a look at this but git said it was up to date on a force push:

```console
╓─[ nixpkgs ] doxygen_sqlite ~/work/nixpkgs
╚═> abathur on 528830e5 $ git rebase --onto origin/staging... origin/master
Successfully rebased and updated refs/heads/doxygen_sqlite.

╓─[ nixpkgs ] doxygen_sqlite ~/work/nixpkgs
╚═> abathur on 528830e5 $ git push abathur doxygen_sqlite --force-with-lease
Everything up-to-date
```

Is that ~normalish, or a smell that I'm about to ping everyone?
