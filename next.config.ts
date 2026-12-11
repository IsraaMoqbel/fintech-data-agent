import type { NextConfig } from "next";

const nextConfig: NextConfig = {
  // Self-contained server bundle for the Docker image (see Dockerfile).
  output: "standalone",
  // node-postgres must run as a plain Node dependency, not be bundled.
  serverExternalPackages: ["pg"],
  poweredByHeader: false,
};

export default nextConfig;
