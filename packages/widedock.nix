{ stdenvNoCC, fetchFromGitHub, crackGapWidth ? 0, crackGapStateFile ? "" }:
stdenvNoCC.mkDerivation {
  pname = "widedock";
  version = "0-unstable-2026-12-09";

  src = fetchFromGitHub {
    owner = "markokraemer";
    repo = "widedock";
    rev = "630eb0b6f811dee7cf7f09b25d166a75689c93e2";
    hash = "sha256-M3lBX78Gk1zUuY6uvhqDmxKgu5o5/v7SrBB8BRnvP8U=";
  };

  patches = [ ./widedock-crack-gap.patch ];

  postPatch = ''
    substituteInPlace Sources/DockController.swift \
      --replace-fail @crackGapWidth@ ${toString crackGapWidth} \
      --replace-fail @crackGapStateFile@ ${crackGapStateFile}
  '';

  __noChroot = true;
  dontFixup = true;

  buildPhase = ''
    runHook preBuild
    export DEVELOPER_DIR=$(/usr/bin/xcode-select -p)
    export HOME=$TMPDIR
    export PATH=/usr/bin:/bin:/usr/sbin:/sbin
    unset SDKROOT
    app=WideDock.app
    mkdir -p $app/Contents/MacOS $app/Contents/Resources
    cp Info.plist $app/Contents/Info.plist
    /usr/bin/xcrun swiftc -O -swift-version 5 -parse-as-library -disable-sandbox \
      -target arm64-apple-macos14.0 \
      -o $app/Contents/MacOS/WideDock Sources/*.swift
    /usr/bin/codesign --force --sign - --identifier ai.kortix.widedock $app
    runHook postBuild
  '';

  installPhase = ''
    runHook preInstall
    mkdir -p $out/Applications
    cp -R WideDock.app $out/Applications/
    runHook postInstall
  '';

  meta = {
    description = "macOS Dock replacement that uses the full width of the screen";
    homepage = "https://github.com/markokraemer/widedock";
    platforms = [ "aarch64-darwin" ];
  };
}
