lib:
with lib; {
  datadir = mkOption {
    type = types.nullOr types.str;
    default = null;
    description = "Data directory for Reth. Defaults to '%S/reth-\<name\>', which generally resolves to /var/lib/reth-\<name\>.";
  };

  port = mkOption {
    type = types.port;
    default = 30303;
    description = "Network listening port.";
  };

  discovery = {
    disable = mkOption {
      type = types.bool;
      default = false;
      description = "Disable the discovery service";
    };

    disableDns = mkOption {
      type = types.bool;
      default = false;
      description = "Disable the DNS discovery";
    };

    disableDiscv4 = mkOption {
      type = types.bool;
      default = false;
      description = "Disable Discv4 discovery";
    };

    enableDiscv5 = mkOption {
      type = types.bool;
      default = false;
      description = "Enable Discv5 discovery";
    };

    addr = mkOption {
      type = types.nullOr types.str;
      default = null;
      description = "The UDP address to use for devp2p peer discovery version 4";
      example = "0.0.0.0";
    };

    port = mkOption {
      type = types.nullOr types.port;
      default = null;
      description = "The UDP port to use for devp2p peer discovery version 4";
      example = 30303;
    };
  };

  trustedPeers = mkOption {
    type = types.nullOr (types.listOf types.str);
    default = null;
    description = "Comma separated enode URLs of trusted peers for P2P connections";
    example = ["enode://abcd@192.168.0.1:30303"];
  };

  trustedOnly = mkOption {
    type = types.bool;
    default = false;
    description = "Connect to or accept from trusted peers only";
  };

  bootnodes = mkOption {
    type = types.nullOr (types.listOf types.str);
    default = null;
    description = "Comma separated enode URLs for P2P discovery bootstrap";
  };

  maxOutboundPeers = mkOption {
    type = types.nullOr types.int;
    default = null;
    description = "Maximum number of outbound requests";
    example = 100;
  };

  maxInboundPeers = mkOption {
    type = types.nullOr types.int;
    default = null;
    description = "Maximum number of inbound requests";
    example = 30;
  };

  chain = mkOption {
    type = types.enum [
      "mainnet"
      "sepolia"
      "holesky"
      "hoodi"
      "dev"
    ];
    default = "mainnet";
    description = "Name of the network to join. If null the network is mainnet.";
  };

  full = mkOption {
    type = types.bool;
    default = false;
    description = "Run full node. Only the most recent [`MINIMUM_PRUNING_DISTANCE`] block states are stored. This flag takes priority over pruning configuration in reth.toml";
  };

  http = {
    enable = mkOption {
      type = types.bool;
      default = true;
      description = "Enable HTTP-RPC server";
    };

    addr = mkOption {
      type = types.str;
      default = "127.0.0.1";
      description = "HTTP-RPC server listening interface.";
    };

    port = mkOption {
      type = types.port;
      default = 8545;
      description = "HTTP-RPC server listening port.";
    };

    disableCompression = mkOption {
      type = types.bool;
      default = false;
      description = "Disable compression for HTTP responses";
    };

    corsdomain = mkOption {
      type = types.nullOr (types.listOf types.str);
      default = null;
      description = "List of domains from which to accept cross origin requests.";
      example = ["*"];
    };

    api = mkOption {
      type = types.nullOr (types.listOf types.str);
      description = "API's offered over the HTTP-RPC interface.";
      example = ["net" "eth"];
    };
  };

  ws = {
    enable = mkEnableOption "Reth WebSocket API";
    addr = mkOption {
      type = types.nullOr types.str;
      default = null;
      description = "WS server listening interface.";
      example = "127.0.0.1";
    };

    port = mkOption {
      type = types.nullOr types.port;
      default = null;
      description = "WS server listening port.";
      example = 8545;
    };

    origins = mkOption {
      type = types.nullOr (types.listOf types.str);
      default = null;
      description = "List of origins from which to accept `WebSocket` requests";
    };

    api = mkOption {
      type = types.nullOr (types.listOf types.str);
      default = null;
      description = "API's offered over the WS interface.";
      example = ["net" "eth"];
    };
  };

  authrpc = {
    addr = mkOption {
      type = types.str;
      default = "127.0.0.1";
      description = "HTTP-RPC server listening interface for the Engine API.";
    };

    port = mkOption {
      type = types.port;
      default = 8551;
      description = "HTTP-RPC server listening port for the Engine API";
    };

    jwtsecret = mkOption {
      type = types.nullOr types.str;
      default = null;
      description = "Path to the token that ensures safe connection between CL and EL.";
      example = "/var/run/reth/jwtsecret";
    };
  };

  metrics = {
    enable = mkEnableOption "Enable Prometheus metrics collection and reporting.";

    addr = mkOption {
      type = types.str;
      default = "127.0.0.1";
      description = "Enable stand-alone metrics HTTP server listening interface.";
    };

    port = mkOption {
      type = types.port;
      default = 6060;
      description = "Metrics HTTP server listening port";
    };
  };

  rpc = {
    maxRequestSize = mkOption {
      type = types.nullOr types.int;
      default = null;
      description = "Set the maximum RPC request payload size for both HTTP and WS in megabytes";
      example = 15;
    };

    maxResponseSize = mkOption {
      type = types.nullOr types.int;
      default = null;
      description = "Set the maximum RPC response payload size for both HTTP and WS in megabytes";
      example = 160;
    };

    maxSubscriptionsPerConnection = mkOption {
      type = types.nullOr types.int;
      default = null;
      description = "Set the maximum concurrent subscriptions per connection";
      example = 1024;
    };

    maxConnections = mkOption {
      type = types.nullOr types.int;
      default = null;
      description = "Maximum number of RPC server connections";
      example = 500;
    };

    maxTracingRequests = mkOption {
      type = types.nullOr types.int;
      default = null;
      description = "Maximum number of concurrent tracing requests";
    };

    maxTraceFilterBlocks = mkOption {
      type = types.nullOr types.int;
      default = null;
      description = "Maximum number of blocks for trace_filter requests";
      example = 100;
    };

    maxBlocksPerFilter = mkOption {
      type = types.nullOr types.int;
      default = null;
      description = "Maximum number of blocks that could be scanned per filter request. (0 = entire chain)";
      example = 100000;
    };

    maxLogsPerResponse = mkOption {
      type = types.nullOr types.int;
      default = null;
      description = "Maximum number of logs that can be returned in a single response. (0 = no limit)";
      example = 20000;
    };

    gascap = mkOption {
      type = types.nullOr types.int;
      default = null;
      description = "Maximum gas limit for eth_call and call tracing RPC methods";
      example = 50000000;
    };

    txfeecap = mkOption {
      type = types.nullOr types.float;
      default = null;
      description = "Maximum eth transaction fee (in ether) that can be sent via the RPC APIs (0 = no cap)";
      example = 1.0;
    };

    maxSimulateBlocks = mkOption {
      type = types.nullOr types.int;
      default = null;
      description = "Maximum number of blocks for eth_simulateV1 call";
      example = 256;
    };

    ethProofWindow = mkOption {
      type = types.nullOr types.int;
      default = null;
      description = "The maximum proof window for historical proof generation";
      example = 0;
    };

    proofPermits = mkOption {
      type = types.nullOr types.int;
      default = null;
      description = "Maximum number of concurrent getproof requests";
      example = 25;
    };
  };

  db = {
    logLevel = mkOption {
      type = types.nullOr (types.enum ["fatal" "error" "warn" "notice" "verbose" "debug" "trace" "extra"]);
      default = null;
      description = "Database logging level. Levels higher than 'notice' require a debug build";
    };

    exclusive = mkOption {
      type = types.nullOr types.bool;
      default = null;
      description = "Open environment in exclusive/monopolistic mode. Makes it possible to open a database on an NFS volume";
    };

    maxSize = mkOption {
      type = types.nullOr types.str;
      default = null;
      description = "Maximum database size (e.g., 4TB, 8MB)";
      example = "4TB";
    };

    growthStep = mkOption {
      type = types.nullOr types.str;
      default = null;
      description = "Database growth step (e.g., 4GB, 4KB)";
      example = "4GB";
    };

    readTransactionTimeout = mkOption {
      type = types.nullOr types.int;
      default = null;
      description = "Read transaction timeout in seconds, 0 means no timeout";
    };

    maxReaders = mkOption {
      type = types.nullOr types.int;
      default = null;
      description = "Maximum number of readers allowed to access the database concurrently";
    };
  };

  engine = {
    persistenceThreshold = mkOption {
      type = types.nullOr types.int;
      default = null;
      description = "Configure persistence threshold for engine experimental";
      example = 2;
    };

    memoryBlockBufferTarget = mkOption {
      type = types.nullOr types.int;
      default = null;
      description = "Configure the target number of blocks to keep in memory";
      example = 0;
    };

    legacyStateRoot = mkOption {
      type = types.bool;
      default = false;
      description = "Enable legacy state root";
    };

    disableCachingAndPrewarming = mkOption {
      type = types.bool;
      default = false;
      description = "Disable cross-block caching and parallel prewarming";
    };

    parallelSparseTrie = mkOption {
      type = types.bool;
      default = false;
      description = "Enable the parallel sparse trie in the engine";
    };

    stateProviderMetrics = mkOption {
      type = types.bool;
      default = false;
      description = "Enable state provider latency metrics";
    };

    crossBlockCacheSize = mkOption {
      type = types.nullOr types.int;
      default = null;
      description = "Configure the size of cross-block cache in megabytes";
      example = 4096;
    };

    stateRootTaskCompareUpdates = mkOption {
      type = types.bool;
      default = false;
      description = "Enable comparing trie updates from the state root task to the trie updates from the regular state root calculation";
    };

    acceptExecutionRequestsHash = mkOption {
      type = types.bool;
      default = false;
      description = "Enables accepting requests hash instead of an array of requests in engine_newPayloadV4";
    };

    maxProofTaskConcurrency = mkOption {
      type = types.nullOr types.int;
      default = null;
      description = "Configure the maximum number of concurrent proof tasks";
      example = 256;
    };

    reservedCpuCores = mkOption {
      type = types.nullOr types.int;
      default = null;
      description = "Configure the number of reserved CPU cores for non-reth processes";
      example = 1;
    };

    disablePrecompileCache = mkOption {
      type = types.bool;
      default = false;
      description = "Disable precompile cache";
    };

    stateRootFallback = mkOption {
      type = types.bool;
      default = false;
      description = "Enable state root fallback, useful for testing";
    };

    alwaysProcessPayloadAttributesOnCanonicalHead = mkOption {
      type = types.bool;
      default = false;
      description = "Always process payload attributes and begin a payload build process even if forkchoiceState.headBlockHash is already the canonical head or an ancestor";
    };
  };

  log = let
    mkFormatOpt = channel:
      mkOption {
        type = types.nullOr (types.enum ["terminal" "log-fmt" "json"]);
        default = null;
        description = "The format to use for logs written to ${channel}.";
        example = "log-fmt";
      };
    mkFilterOpt = channel:
      mkOption {
        type = types.nullOr types.str;
        default = null;
        description = "The filter to use for logs written to ${channel}.";
        example = "info";
      };
  in {
    stdout = {
      format = mkFormatOpt "stdout";
      filter = mkFilterOpt "stdout";
    };
    file = {
      format = mkFormatOpt "the log file";
      filter = mkFilterOpt "the log file";
      directory = mkOption {
        type = types.nullOr types.str;
        default = null;
        description = "The path to put log files in";
        example = "/var/log/reth";
      };
    };
    journald = {
      filter = mkFilterOpt "journald";
    };
  };
}
