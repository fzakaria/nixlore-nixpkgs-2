From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lombok: add bin output with lombok wrapper script
Date: Fri, 01 Jan 2021 11:38:57 +0000
Message-ID: <103646.c753306095@nixpkgs.nixlore.dev>
In-Reply-To: <103646@nixpkgs.nixlore.dev>
References: <103646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103646#issuecomment-753306095
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry about the delay. No, it needs to be jdk since the lombok tool uses `tools.jar`, which is only distributed in jdk.
