From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Deprecate usage of OpenGL utilties and NixOS options.
Date: Fri, 15 Oct 2021 20:25:39 +0000
Message-ID: <141803.c944639423@nixpkgs.nixlore.dev>
In-Reply-To: <141803@nixpkgs.nixlore.dev>
References: <141803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141803#issuecomment-944639423
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the transition period ( NixOS 21.11), I think keeping the old `/run/opengl-driver` would help alleviate a lot of the pain, would just like to get the ball rolling away from using `opengl` explicitly
