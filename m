From: "tfmoraes" <tfmoraes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vtk_9: init at 9.0.1
Date: Fri, 14 Aug 2020 20:14:09 +0000
Message-ID: <95450.c674253879@nixpkgs.nixlore.dev>
In-Reply-To: <95450@nixpkgs.nixlore.dev>
References: <95450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95450#issuecomment-674253879
X-GitHub-Login: tfmoraes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would probably make this three commits:
> 
> ```
> vtk_8: pin at 8.2.0
> vtk: 8.2.0 -> 9.0.1
> python3Packages.vtk: init at 9.0.1
> ```

What do you think about keeping the python3Packages.vtk using VTK7? Or you think it's better to add a python3Packages.vtk_7?
