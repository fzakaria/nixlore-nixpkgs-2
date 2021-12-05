From: "Qubasa" <Qubasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imhex: init at 1.11.1
Date: Sun, 05 Dec 2021 16:31:09 +0000
Message-ID: <148646.c986260824@nixpkgs.nixlore.dev>
In-Reply-To: <148646@nixpkgs.nixlore.dev>
References: <148646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148646#issuecomment-986260824
X-GitHub-Login: Qubasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ah @SuperSandro2000 I changed `postFixup` phase back to `fixupPhase` because the fixupPhase broke something
