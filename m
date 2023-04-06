From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mgba: cleanup derivation
Date: Thu, 06 Apr 2023 20:20:17 +0000
Message-ID: <224531.r1375522457@nixpkgs.nixlore.dev>
In-Reply-To: <224531@nixpkgs.nixlore.dev>
References: <224531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224531#pullrequestreview-1375522457
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please, include in the body of commit message an explicit mention about the removal. Something like:

```
mgba: cleanup

- Remove unused imagemagick dependency
- Use default ffmpeg
```

Besides, LGTM.
