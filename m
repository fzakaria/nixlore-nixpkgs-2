From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meteor: 1.12 -> 2.1
Date: Thu, 04 Mar 2021 13:40:08 +0000
Message-ID: <115037.r604109064@nixpkgs.nixlore.dev>
In-Reply-To: <115037@nixpkgs.nixlore.dev>
References: <115037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115037#pullrequestreview-604109064
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/115037#issuecomment-790622056)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-115037]$ ./results/meteor/bin/meteor run android
run: You're not in a Meteor project directory.
[...]
```

Update looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
