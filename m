From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rwedid: init at 0.3.2
Date: Thu, 15 Jun 2023 14:48:57 +0000
Message-ID: <237942.rc1231135023@nixpkgs.nixlore.dev>
In-Reply-To: <237942@nixpkgs.nixlore.dev>
References: <237942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237942#discussion_r1231135023
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
> @@ -16,6 +16,8 @@
>  
>  - [GoToSocial](https://gotosocial.org/), an ActivityPub social network server, written in Golang. Available as [services.gotosocial](#opt-services.gotosocial.enable).
>  
> +- [rwedid](https://codeberg.org/ral/rwedid), A tool to read and write EDID data over an I2C bus. Available as [programs.rwedid](#opt-programs.river.enable).

```suggestion
- [rwedid](https://codeberg.org/ral/rwedid), A tool to read and write EDID data over an I2C bus. Available as [programs.rwedid](#opt-programs.rwedid.enable).
```
