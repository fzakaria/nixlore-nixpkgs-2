From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-compute-config: Reintroduce fetch-ssh-keys
Date: Sun, 14 Feb 2021 14:34:17 +0000
Message-ID: <110784.c778786401@nixpkgs.nixlore.dev>
In-Reply-To: <110784@nixpkgs.nixlore.dev>
References: <110784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110784#issuecomment-778786401
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli Yes, it could be interesting when / if it gains support for managing host keys. For authorized keys, wouldn't `oslogin` be recommended?
