From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libquotient: 0.6.0 -> 0.6.2
Date: Wed, 25 Nov 2020 15:11:36 +0000
Message-ID: <101676.c733765777@nixpkgs.nixlore.dev>
In-Reply-To: <101676@nixpkgs.nixlore.dev>
References: <101676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101676#issuecomment-733765777
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

quaternion:
```
CMake Error at CMakeLists.txt:82 (find_package):
  By not providing "FindQMatrixClient.cmake" in CMAKE_MODULE_PATH this
  project has asked CMake to find a package configuration file provided by
  "QMatrixClient", but CMake did not find one.

  Could not find a package configuration file provided by "QMatrixClient"
  (requested version 0.5.1) with any of the following names:

    QMatrixClientConfig.cmake
    qmatrixclient-config.cmake

  Add the installation prefix of "QMatrixClient" to CMAKE_PREFIX_PATH or set
  "QMatrixClient_DIR" to a directory containing one of the above files.  If
  "QMatrixClient" provides a separate development package or SDK, be sure it
  has been installed.


-- Configuring incomplete, errors occurred!
```

Unrelated to this update.
