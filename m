From: "paulvictor" <paulvictor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: wazuh-agent
Date: Wed, 03 Sep 2025 10:21:28 +0000
Message-ID: <230623.c3248635791@nixpkgs.nixlore.dev>
In-Reply-To: <230623@nixpkgs.nixlore.dev>
References: <230623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230623#issuecomment-3248635791
X-GitHub-Login: paulvictor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@basn can you raise an issue at https://github.com/paulvictor/wazuh.nix/issues
To solve the issue you can tune https://github.com/paulvictor/wazuh.nix/blob/main/modules/wazuh-agent/default.nix#L97 to your usecase.
