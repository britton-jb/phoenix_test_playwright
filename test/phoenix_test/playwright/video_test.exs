defmodule PhoenixTest.Playwright.VideoConfigTest do
  use ExUnit.Case, async: true

  alias PhoenixTest.Playwright.Config

  describe "record_video config" do
    test "record_video: true is accepted as a valid config option" do
      assert config = Config.validate!(record_video: true)
      assert config[:record_video]
    end

    test "record_video: false is accepted" do
      assert config = Config.validate!(record_video: false)
      refute config[:record_video]
    end

    test "record_video with size option is accepted" do
      assert config = Config.validate!(record_video: [size: %{width: 640, height: 480}])
      assert config[:record_video] == [size: %{width: 640, height: 480}]
    end

    test "record_video is included in setup_keys for per-test override via @tag" do
      assert :record_video in Config.setup_keys()
    end
  end
end

defmodule PhoenixTest.Playwright.VideoRecordingTest do
  # Video recording adds overhead to browser operations; the default PW_TIMEOUT
  # of 500ms in this test project is too tight. In real usage, the default 2000ms
  # is sufficient.
  use PhoenixTest.Playwright.Case, async: true

  describe "@tag record_video" do
    @tag record_video: true
    test "saves video on test exit (for verification in CI)", %{conn: conn} do
      conn
      |> visit("/pw/live")
      |> assert_has("h1")
    end
  end

  describe "@tag record_video with size" do
    @tag record_video: [size: %{width: 640, height: 480}]
    test "accepts size option (for verification in CI)", %{conn: conn} do
      conn
      |> visit("/pw/live")
      |> assert_has("h1")
    end
  end
end
