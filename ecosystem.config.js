module.exports = {
  apps: [
    {
      name: "sample-backend",
      cwd: "./sample-backend",
      script: "npm",
      args: "start",
      watch: ["config", "src", "package.json", "tsconfig.json"],
      // watch: true,
      // ignore_watch: ["build", "dist", "node_modules"],
      //instances: 0,
      //exec_mode: "cluster",
      //merge_logs: true,
      //"pre-deploy": "npm install && npm run build && pm2 gracefulReload ecosystem.config.js --env development",
      env: {
        NODE_ENV: "production",
        HOST: "0.0.0.0",
        PORT: 1337,
        APP_KEYS: "xxxx",
        API_TOKEN_SALT: "xxxx",
        ADMIN_JWT_SECRET: "xxxx",
        TRANSFER_TOKEN_SALT: "xxxx",
        OPENAI_API_KEY: "sk-xxxx",
        // Database
        DATABASE_CLIENT: "sqlite",
        DATABASE_FILENAME: ".tmp/data.db",
        JWT_SECRET: "xxxx",
        LOCAL_HOST: false
      }
    },
  ]
};