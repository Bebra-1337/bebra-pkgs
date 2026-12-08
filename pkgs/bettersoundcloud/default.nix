{
  lib,
  appimageTools,
  fetchurl,
}:

let
  version = "0.9.0";
  src = fetchurl {
    url = "https://github.com/AlirezaKJ/BetterSoundCloud/releases/download/v${version}/BetterSoundCloud-${version}-linux-x86_64.AppImage";
    hash = "sha256-6ip4uhCB9zyKBsQlh4dJLU47vtUoXED4mOUEuEizFzE=";
  };
in
appimageTools.wrapType2 {
  pname = "bettersoundcloud";
  inherit version src;

  meta = {
    description = "SoundCloud desktop client with Discord RPC, Last.fm, synced lyrics and Widevine DRM";
    homepage = "https://github.com/AlirezaKJ/BetterSoundCloud";
    license = lib.licenses.mit;
    platforms = [ "x86_64-linux" ];
    mainProgram = "bettersoundcloud";
  };
}
