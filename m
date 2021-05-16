From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.aioymaps: init at 1.1.0
Date: Sun, 16 May 2021 20:06:14 +0000
Message-ID: <123273.c841870286@nixpkgs.nixlore.dev>
In-Reply-To: <123273@nixpkgs.nixlore.dev>
References: <123273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123273#issuecomment-841870286
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123273` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- home-assistant

  2 packages built:

- python38Packages.aioymaps
- python39Packages.aioymaps
```bash
FAILED tests/components/mobile_app/test_webhook.py::test_webhook_handle_get_config[pyloop]
```
