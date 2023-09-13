From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minimal-bootstrap.musl: init at 1.2.4
Date: Wed, 13 Sep 2023 07:10:44 +0000
Message-ID: <254888.c1717069704@nixpkgs.nixlore.dev>
In-Reply-To: <254888@nixpkgs.nixlore.dev>
References: <254888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254888#issuecomment-1717069704
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To clarify I'd like to switch to using musl internally in minimal-bootstrap. If the final bootstrap-tools artifact will require glibc for compatibility that can be added in the final stage.
