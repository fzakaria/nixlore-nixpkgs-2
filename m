From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vtk_9: init at 9.0.1
Date: Fri, 14 Aug 2020 20:08:49 +0000
Message-ID: <95450.r467847353@nixpkgs.nixlore.dev>
In-Reply-To: <95450@nixpkgs.nixlore.dev>
References: <95450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95450#pullrequestreview-467847353
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would probably make this three commits:

```
vtk_8: pin at 8.2.0
vtk: 8.2.0 -> 9.0.1
python3Packages.vtk: init at 9.0.1
```
