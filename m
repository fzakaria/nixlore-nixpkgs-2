From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can Systemd 247 "credentials" logic solve secret management for us?
Date: Sat, 16 Jul 2022 11:35:39 +0000
Message-ID: <102397.c1186160412@nixpkgs.nixlore.dev>
In-Reply-To: <102397@nixpkgs.nixlore.dev>
References: <102397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102397#issuecomment-1186160412
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this can be closed now?

(Note that unfortunately we cannot access credentials in ExecStartPre yet: https://github.com/systemd/systemd/issues/19604)
