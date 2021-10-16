From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.robotframework: 4.1.1 -> 4.1.2
Date: Sat, 16 Oct 2021 15:49:05 +0000
Message-ID: <141863.r781369643@nixpkgs.nixlore.dev>
In-Reply-To: <141863@nixpkgs.nixlore.dev>
References: <141863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141863#pullrequestreview-781369643
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/141863

6 packages failed to build:
python38Packages.robotframework-selenium2library python38Packages.robotframework-seleniumlibrary python38Packages.robotframework-tools python39Packages.robotframework-selenium2library python39Packages.robotframework-seleniumlibrary python39Packages.robotframework-tools

14 packages built:
python38Packages.robomachine python38Packages.robotframework python38Packages.robotframework-databaselibrary python38Packages.robotframework-requests python38Packages.robotframework-sshlibrary python38Packages.robotstatuschecker python38Packages.robotsuite python39Packages.robomachine python39Packages.robotframework python39Packages.robotframework-databaselibrary python39Packages.robotframework-requests python39Packages.robotframework-sshlibrary python39Packages.robotstatuschecker python39Packages.robotsuite
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
