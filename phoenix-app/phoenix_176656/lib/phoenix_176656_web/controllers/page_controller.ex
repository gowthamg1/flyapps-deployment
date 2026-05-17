defmodule Phoenix176656Web.PageController do
  use Phoenix176656Web, :controller

  def home(conn, _params) do
    metadata = fetch_fly_metadata()

    render(conn, :home, metadata: metadata)
  end

  defp fetch_fly_metadata do
    %{
      id: System.get_env("FLY_MACHINE_ID") || "unknown",
      name: System.get_env("FLY_MACHINE_NAME") || "unknown",
      image: System.get_env("FLY_IMAGE_REF") || "unknown",
      created_at: System.get_env("FLY_MACHINE_CREATED_AT") || "unknown",
      region: System.get_env("FLY_REGION") || "unknown",
      private_ip: System.get_env("FLY_PRIVATE_IP") || "unknown",
      state: System.get_env("FLY_MACHINE_STATE") || "unknown"
    }
  end
end