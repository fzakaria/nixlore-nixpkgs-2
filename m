From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strace: assert isLinux to avoid eval error on darwin
Date: Fri, 02 Apr 2021 12:22:36 +0000
Message-ID: <114974.c812507450@nixpkgs.nixlore.dev>
In-Reply-To: <114974@nixpkgs.nixlore.dev>
References: <114974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114974#issuecomment-812507450
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 @SuperSandro2000 Any updates? This still is the only package that breaks evaluation unnecessarily on darwin when querying over buildInputs.
