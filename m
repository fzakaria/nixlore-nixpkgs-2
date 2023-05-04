From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: 112.0.5615.165 -> 113.0.5672.63
Date: Thu, 04 May 2023 14:29:52 +0000
Message-ID: <229759.c1534886538@nixpkgs.nixlore.dev>
In-Reply-To: <229759@nixpkgs.nixlore.dev>
References: <229759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229759#issuecomment-1534886538
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran a local build + the VM test just to be sure this won't unnecessarily block the channel (I did test M113 in the past but it was 2-3 weeks ago):
```
/nix/store/n940122s1mif8gx7p0rylj0rxaagqm9c-chromium-113.0.5672.63
/nix/store/2z5r36p5an8s7p998gcnh23jflw0xnxk-vm-test-run-chromium-stable
```
