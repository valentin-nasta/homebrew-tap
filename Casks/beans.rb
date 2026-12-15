cask "beans" do
  arch arm: "arm64", intel: "x86_64"
  os macos: "Darwin", linux: "Linux"

  version "0.4.2"
  sha256 arm:          "b0fc3be6d8cad16000ef7af2cfbd5fe780f6de3858e5bbe1d7d96dbe8d7e002a",
         intel:        "fce4206affb0b5cca5d013e7bc856372521218ad1d381e455d17cde37fafbf32",
         arm64_linux:  "fc5ede1fd605963cd575d2577a9c8c3cf89abc8d60e9787a1f0390e2067f20df",
         x86_64_linux: "266d1e4dc7392c38131c4842c60cbd2f14d5e5f7a520bc297a9b9056fda7fcd0"

  url "https://github.com/hmans/beans/releases/download/v#{version}/beans_#{os}_#{arch}.tar.gz"
  name "beans"
  desc "Agentic-first issue tracker"
  homepage "https://github.com/hmans/beans"

  livecheck do
    url :url
    strategy :github_latest
  end

  binary "beans"

  postflight_steps do
    on_macos do
      run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}/beans"]
    end
  end

  zap :not_required
end
