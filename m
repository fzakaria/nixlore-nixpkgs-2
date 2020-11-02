From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] f3: 7.2 -> 8.0
Date: Mon, 02 Nov 2020 20:09:13 +0000
Message-ID: <102415.r521957587@nixpkgs.nixlore.dev>
In-Reply-To: <102415@nixpkgs.nixlore.dev>
References: <102415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102415#pullrequestreview-521957587
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

tested binaries, looks good
Changelog:
```
Version 8.0 - Oct 29, 2020

    * f3read: add parameter --max-read-rate
    * f3read: report speed, percentage, remaining time like f3write
    * f3write: improve speed measurement (commit 791acdc32627...)
    * f3probe: handle rare assetion failure (issue #82 ENODATA)
```

Reviewed-by: makefu <makefu@users.noreply.github.com>
