From: "betaboon" <betaboon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware/ipu6: Improve the enable description
Date: Mon, 10 Apr 2023 16:39:30 +0000
Message-ID: <225598.c1502039087@nixpkgs.nixlore.dev>
In-Reply-To: <225598@nixpkgs.nixlore.dev>
References: <225598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225598#issuecomment-1502039087
X-GitHub-Login: betaboon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

typo in commit-message-body:
```
The module is doing _much_ more than just enabling the ipu6 kernel
module, so extending the enable options scope to support for these
camera modules seems a better fit.
```

otherwise LGTM
