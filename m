From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] httpie: 2.6.0 -> 3.0.1
Date: Tue, 25 Jan 2022 09:34:28 +0000
Message-ID: <156466.c1020986286@nixpkgs.nixlore.dev>
In-Reply-To: <156466@nixpkgs.nixlore.dev>
References: <156466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156466#issuecomment-1020986286
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like a flaky test upstream, which is why the first build failed for me. A re-run fixed it. I'm not sure if/how to mark a package as "possibly has flaky test" but that seems like a useful signal for packages that depend on a test-suite that could have flaky tests.

Just disable/ignore the test.

---


Also there is 3.0.2 out.
