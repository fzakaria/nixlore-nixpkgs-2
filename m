From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fwupd: 1.4.2 -> 1.4.4
Date: Tue, 16 Jun 2020 09:32:23 +0000
Message-ID: <90539.r431327203@nixpkgs.nixlore.dev>
In-Reply-To: <90539@nixpkgs.nixlore.dev>
References: <90539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90539#pullrequestreview-431327203
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Changes look okay:

- https://github.com/fwupd/fwupd/compare/1.4.2...1.4.3
- https://github.com/fwupd/fwupd/compare/1.4.3...1.4.4

Also added a test for checking consistency of the `passthru` attributes and that passes as well.

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
