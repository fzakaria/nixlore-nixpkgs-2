From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] docker_24: init at 24.0.5
Date: Tue, 01 Aug 2023 06:59:39 +0000
Message-ID: <225309.r1556288002@nixpkgs.nixlore.dev>
In-Reply-To: <225309@nixpkgs.nixlore.dev>
References: <225309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225309#pullrequestreview-1556288002
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thank you, looks good, we can hopefully get man pages working again later. i think we probably want to call this `docker_24` rather than `docker_24_0` because semver. It's unlikely we'd want 24.0 and 24.1 packaged together.

Reviewed-by: amaxine <amaxine@users.noreply.github.com>
