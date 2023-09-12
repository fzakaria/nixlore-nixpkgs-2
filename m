From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/frp: init frp module with a test
Date: Tue, 12 Sep 2023 13:20:15 +0000
Message-ID: <253995.rc1323034796@nixpkgs.nixlore.dev>
In-Reply-To: <253995.patch.f5a6aa1a1f47@nixpkgs.nixlore.dev>
References: <253995@nixpkgs.nixlore.dev> <253995.patch.f5a6aa1a1f47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253995#discussion_r1323034796
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
> @@ -16,6 +16,8 @@
>  
>  - [acme-dns](https://github.com/joohoi/acme-dns), a limited DNS server to handle ACME DNS challenges easily and securely. Available as [services.acme-dns](#opt-services.acme-dns.enable).
>  
> +- [frp](https://github.com/fatedier/frp), a fast reverse proxy to help you expose a local server behind a NAT or firewall to the internet. Available as [services.frp](#opt-services.frp.enable).

```suggestion
- [frp](https://github.com/fatedier/frp), a fast reverse proxy to help you expose a local server behind a NAT or firewall to the Internet. Available as [services.frp](#opt-services.frp.enable).
```
