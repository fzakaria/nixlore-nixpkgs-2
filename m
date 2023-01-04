From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trufflehog: 2.2.1 -> 3.21.0
Date: Wed, 04 Jan 2023 11:06:59 +0000
Message-ID: <208314.r1235709086@nixpkgs.nixlore.dev>
In-Reply-To: <208314@nixpkgs.nixlore.dev>
References: <208314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208314#pullrequestreview-1235709086
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/208314#issuecomment-1370643662)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-208314-1]$ ./results/trufflehog/bin/trufflehog github --repo=https://github.com/home-assistant-ecosystem/python-luftdaten
🐷🔑🐷  TruffleHog. Unearth your secrets. 🐷🔑🐷
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
