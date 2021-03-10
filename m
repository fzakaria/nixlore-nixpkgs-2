From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whois: 5.5.6 -> 5.5.8
Date: Wed, 10 Mar 2021 06:32:29 +0000
Message-ID: <115693.r608369041@nixpkgs.nixlore.dev>
In-Reply-To: <115693@nixpkgs.nixlore.dev>
References: <115693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115693#pullrequestreview-608369041
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/115693#issuecomment-794961829)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-115693]$ ./results/whois/bin/whois nixos.org
Domain Name: NIXOS.ORG
Registry Domain ID: D141719318-LROR
Registrar WHOIS Server: whois.udag.net
Registrar URL: https://www.united-domains.de/whois-suche
[...]
```

Update looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
