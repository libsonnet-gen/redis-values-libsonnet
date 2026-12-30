{
  auth: {
    acl: {
      // Transforms each element using the function f.
      mapUsers(f): { auth+: { acl+: { users: std.map(f, super.users) } } },
      // Enables the support of the Redis ACL system
      //
      // Default: `false`
      withEnabled(enabled): { auth+: { acl+: { enabled: enabled } } },
      // Enables the support of the Redis ACL system for Sentinel Nodes
      //
      // Default: `false`
      withSentinel(sentinel): { auth+: { acl+: { sentinel: sentinel } } },
      // Name of the Secret, containing user credentials for ACL users. Keys must match usernames.
      //
      // Default: `""`
      withUserSecret(userSecret): { auth+: { acl+: { userSecret: userSecret } } },
      // A list of the configured users in the Redis ACL system
      withUsers(users): { auth+: { acl+: { users: if std.isArray(v=users) then users else [users] } } },
      // A list of the configured users in the Redis ACL system
      //
      // **Note:** This function appends passed data to existing values
      withUsersMixin(users): { auth+: { acl+: { users+: if std.isArray(v=users) then users else [users] } } },
    },
    withAcl(acl): { auth+: { acl: acl } },
    // **Note:** This function merges passed data with existing values
    withAclMixin(acl): { auth+: { acl+: acl } },
    // Enable password authentication
    //
    // Default: `true`
    withEnabled(enabled): { auth+: { enabled: enabled } },
    // The name of an existing secret with Redis(R) credentials
    //
    // Default: `""`
    withExistingSecret(existingSecret): { auth+: { existingSecret: existingSecret } },
    // Password key to be retrieved from existing secret
    //
    // Default: `""`
    withExistingSecretPasswordKey(existingSecretPasswordKey): { auth+: { existingSecretPasswordKey: existingSecretPasswordKey } },
    // Redis(R) password
    //
    // Default: `""`
    withPassword(password): { auth+: { password: password } },
    // Enable authentication on sentinels too
    //
    // Default: `true`
    withSentinel(sentinel): { auth+: { sentinel: sentinel } },
    // Mount password file from secret
    //
    // Default: `true`
    withUsePasswordFileFromSecret(usePasswordFileFromSecret): { auth+: { usePasswordFileFromSecret: usePasswordFileFromSecret } },
    // Mount credentials as files instead of using an environment variable
    //
    // Default: `true`
    withUsePasswordFiles(usePasswordFiles): { auth+: { usePasswordFiles: usePasswordFiles } },
  },
  // Values of the `common` subchart.
  common: {
    // Default: `"common-chart"`
    withExampleValue(exampleValue): { common+: { exampleValue: exampleValue } },
  },
  diagnosticMode: {
    // Transforms each element using the function f.
    mapArgs(f): { diagnosticMode+: { args: std.map(f, super.args) } },
    // Transforms each element using the function f.
    mapCommand(f): { diagnosticMode+: { command: std.map(f, super.command) } },
    // Args to override all containers in the deployment
    withArgs(args): { diagnosticMode+: { args: if std.isArray(v=args) then args else [args] } },
    // Args to override all containers in the deployment
    //
    // **Note:** This function appends passed data to existing values
    withArgsMixin(args): { diagnosticMode+: { args+: if std.isArray(v=args) then args else [args] } },
    // Command to override all containers in the deployment
    withCommand(command): { diagnosticMode+: { command: if std.isArray(v=command) then command else [command] } },
    // Command to override all containers in the deployment
    //
    // **Note:** This function appends passed data to existing values
    withCommandMixin(command): { diagnosticMode+: { command+: if std.isArray(v=command) then command else [command] } },
    // Enable diagnostic mode (all probes will be disabled and the command will be overridden)
    //
    // Default: `false`
    withEnabled(enabled): { diagnosticMode+: { enabled: enabled } },
  },
  global: {
    compatibility: {
      openshift: {
        // Adapt the securityContext sections of the deployment to make them compatible with Openshift restricted-v2 SCC: remove runAsUser, runAsGroup and fsGroup and let the platform use their allowed default IDs. Possible values: auto (apply if the detected running cluster is Openshift), force (perform the adaptation always), disabled (do not perform adaptation)
        //
        // Default: `"auto"`
        withAdaptSecurityContext(adaptSecurityContext): { global+: { compatibility+: { openshift+: { adaptSecurityContext: adaptSecurityContext } } } },
      },
      withOpenshift(openshift): { global+: { compatibility+: { openshift: openshift } } },
      // **Note:** This function merges passed data with existing values
      withOpenshiftMixin(openshift): { global+: { compatibility+: { openshift+: openshift } } },
    },
    // Transforms each element using the function f.
    mapImagePullSecrets(f): { global+: { imagePullSecrets: std.map(f, super.imagePullSecrets) } },
    redis: {
      // Global Redis(R) password (overrides `auth.password`)
      //
      // Default: `""`
      withPassword(password): { global+: { redis+: { password: password } } },
    },
    security: {
      // Allows skipping image verification
      //
      // Default: `false`
      withAllowInsecureImages(allowInsecureImages): { global+: { security+: { allowInsecureImages: allowInsecureImages } } },
    },
    withCompatibility(compatibility): { global+: { compatibility: compatibility } },
    // **Note:** This function merges passed data with existing values
    withCompatibilityMixin(compatibility): { global+: { compatibility+: compatibility } },
    // Default value for the FIPS configuration (allowed values: '', restricted, relaxed, off). Can be overridden by the 'fips' object
    //
    // Default: `"restricted"`
    withDefaultFips(defaultFips): { global+: { defaultFips: defaultFips } },
    // Global default StorageClass for Persistent Volume(s)
    //
    // Default: `""`
    withDefaultStorageClass(defaultStorageClass): { global+: { defaultStorageClass: defaultStorageClass } },
    // Global Docker registry secret names as an array
    withImagePullSecrets(imagePullSecrets): { global+: { imagePullSecrets: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } },
    // Global Docker registry secret names as an array
    //
    // **Note:** This function appends passed data to existing values
    withImagePullSecretsMixin(imagePullSecrets): { global+: { imagePullSecrets+: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } },
    // Global Docker image registry
    //
    // Default: `""`
    withImageRegistry(imageRegistry): { global+: { imageRegistry: imageRegistry } },
    withRedis(redis): { global+: { redis: redis } },
    // **Note:** This function merges passed data with existing values
    withRedisMixin(redis): { global+: { redis+: redis } },
    withSecurity(security): { global+: { security: security } },
    // **Note:** This function merges passed data with existing values
    withSecurityMixin(security): { global+: { security+: security } },
    // DEPRECATED: use global.defaultStorageClass instead
    //
    // Default: `""`
    withStorageClass(storageClass): { global+: { storageClass: storageClass } },
  },
  image: {
    // Transforms each element using the function f.
    mapPullSecrets(f): { image+: { pullSecrets: std.map(f, super.pullSecrets) } },
    // Enable image debug mode
    //
    // Default: `false`
    withDebug(debug): { image+: { debug: debug } },
    // Redis(R) image digest in the way sha256:aa.... Please note this parameter, if set, will override the tag
    //
    // Default: `""`
    withDigest(digest): { image+: { digest: digest } },
    // Redis(R) image pull policy
    //
    // Default: `"IfNotPresent"`
    withPullPolicy(pullPolicy): { image+: { pullPolicy: pullPolicy } },
    // Redis(R) image pull secrets
    withPullSecrets(pullSecrets): { image+: { pullSecrets: if std.isArray(v=pullSecrets) then pullSecrets else [pullSecrets] } },
    // Redis(R) image pull secrets
    //
    // **Note:** This function appends passed data to existing values
    withPullSecretsMixin(pullSecrets): { image+: { pullSecrets+: if std.isArray(v=pullSecrets) then pullSecrets else [pullSecrets] } },
    // [default: REGISTRY_NAME] Redis(R) image registry
    //
    // Default: `"registry-1.docker.io"`
    withRegistry(registry): { image+: { registry: registry } },
    // [default: REPOSITORY_NAME/redis] Redis(R) image repository
    //
    // Default: `"bitnami/redis"`
    withRepository(repository): { image+: { repository: repository } },
    // Default: `"latest"`
    withTag(tag): { image+: { tag: tag } },
  },
  kubectl: {
    containerSecurityContext: {
      capabilities: {
        // Transforms each element using the function f.
        mapDrop(f): { kubectl+: { containerSecurityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } },
        // Set kubectl containers' Security Context capabilities to drop
        withDrop(drop): { kubectl+: { containerSecurityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } },
        // Set kubectl containers' Security Context capabilities to drop
        //
        // **Note:** This function appends passed data to existing values
        withDropMixin(drop): { kubectl+: { containerSecurityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } },
      },
      seccompProfile: {
        // Set kubectl containers' Security Context seccompProfile
        //
        // Default: `"RuntimeDefault"`
        withType(type): { kubectl+: { containerSecurityContext+: { seccompProfile+: { type: type } } } },
      },
      // Set kubectl containers' Security Context allowPrivilegeEscalation
      //
      // Default: `false`
      withAllowPrivilegeEscalation(allowPrivilegeEscalation): { kubectl+: { containerSecurityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } },
      withCapabilities(capabilities): { kubectl+: { containerSecurityContext+: { capabilities: capabilities } } },
      // **Note:** This function merges passed data with existing values
      withCapabilitiesMixin(capabilities): { kubectl+: { containerSecurityContext+: { capabilities+: capabilities } } },
      // Enabled kubectl containers' Security Context
      //
      // Default: `true`
      withEnabled(enabled): { kubectl+: { containerSecurityContext+: { enabled: enabled } } },
      // Set container's Security Context read-only root filesystem
      //
      // Default: `true`
      withReadOnlyRootFilesystem(readOnlyRootFilesystem): { kubectl+: { containerSecurityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } } },
      // Set kubectl containers' Security Context runAsGroup
      //
      // Default: `1001`
      withRunAsGroup(runAsGroup): { kubectl+: { containerSecurityContext+: { runAsGroup: runAsGroup } } },
      // Set kubectl containers' Security Context runAsNonRoot
      //
      // Default: `true`
      withRunAsNonRoot(runAsNonRoot): { kubectl+: { containerSecurityContext+: { runAsNonRoot: runAsNonRoot } } },
      // Set kubectl containers' Security Context runAsUser
      //
      // Default: `1001`
      withRunAsUser(runAsUser): { kubectl+: { containerSecurityContext+: { runAsUser: runAsUser } } },
      // [object,nullable] Set SELinux options in container
      withSeLinuxOptions(seLinuxOptions): { kubectl+: { containerSecurityContext+: { seLinuxOptions: seLinuxOptions } } },
      // [object,nullable] Set SELinux options in container
      //
      // **Note:** This function merges passed data with existing values
      withSeLinuxOptionsMixin(seLinuxOptions): { kubectl+: { containerSecurityContext+: { seLinuxOptions+: seLinuxOptions } } },
      withSeccompProfile(seccompProfile): { kubectl+: { containerSecurityContext+: { seccompProfile: seccompProfile } } },
      // **Note:** This function merges passed data with existing values
      withSeccompProfileMixin(seccompProfile): { kubectl+: { containerSecurityContext+: { seccompProfile+: seccompProfile } } },
    },
    fips: {
      // Configure Golang FIPS mode: '', 'restricted', 'relaxed', 'off'. If empty (""), 'global.defaultFips' would be used
      //
      // Default: `"relaxed"`
      withGolang(golang): { kubectl+: { fips+: { golang: golang } } },
      // Configure OpenSSL FIPS mode: '', 'restricted', 'relaxed', 'off'. If empty (""), 'global.defaultFips' would be used
      //
      // Default: `""`
      withOpenssl(openssl): { kubectl+: { fips+: { openssl: openssl } } },
    },
    image: {
      // Transforms each element using the function f.
      mapPullSecrets(f): { kubectl+: { image+: { pullSecrets: std.map(f, super.pullSecrets) } } },
      // Kubectl image digest in the way sha256:aa.... Please note this parameter, if set, will override the tag
      //
      // Default: `""`
      withDigest(digest): { kubectl+: { image+: { digest: digest } } },
      // Kubectl image pull policy
      //
      // Default: `"IfNotPresent"`
      withPullPolicy(pullPolicy): { kubectl+: { image+: { pullPolicy: pullPolicy } } },
      // Kubectl pull secrets
      withPullSecrets(pullSecrets): { kubectl+: { image+: { pullSecrets: if std.isArray(v=pullSecrets) then pullSecrets else [pullSecrets] } } },
      // Kubectl pull secrets
      //
      // **Note:** This function appends passed data to existing values
      withPullSecretsMixin(pullSecrets): { kubectl+: { image+: { pullSecrets+: if std.isArray(v=pullSecrets) then pullSecrets else [pullSecrets] } } },
      // [default: REGISTRY_NAME] Kubectl image registry
      //
      // Default: `"registry-1.docker.io"`
      withRegistry(registry): { kubectl+: { image+: { registry: registry } } },
      // [default: REPOSITORY_NAME/kubectl] Kubectl image repository
      //
      // Default: `"bitnami/kubectl"`
      withRepository(repository): { kubectl+: { image+: { repository: repository } } },
      // Default: `"latest"`
      withTag(tag): { kubectl+: { image+: { tag: tag } } },
    },
    // Transforms each element using the function f.
    mapCommand(f): { kubectl+: { command: std.map(f, super.command) } },
    resources: {
      // The resources limits for the kubectl containers
      withLimits(limits): { kubectl+: { resources+: { limits: limits } } },
      // The resources limits for the kubectl containers
      //
      // **Note:** This function merges passed data with existing values
      withLimitsMixin(limits): { kubectl+: { resources+: { limits+: limits } } },
      // The requested resources for the kubectl containers
      withRequests(requests): { kubectl+: { resources+: { requests: requests } } },
      // The requested resources for the kubectl containers
      //
      // **Note:** This function merges passed data with existing values
      withRequestsMixin(requests): { kubectl+: { resources+: { requests+: requests } } },
    },
    // kubectl command to execute
    withCommand(command): { kubectl+: { command: if std.isArray(v=command) then command else [command] } },
    // kubectl command to execute
    //
    // **Note:** This function appends passed data to existing values
    withCommandMixin(command): { kubectl+: { command+: if std.isArray(v=command) then command else [command] } },
    withContainerSecurityContext(containerSecurityContext): { kubectl+: { containerSecurityContext: containerSecurityContext } },
    // **Note:** This function merges passed data with existing values
    withContainerSecurityContextMixin(containerSecurityContext): { kubectl+: { containerSecurityContext+: containerSecurityContext } },
    withFips(fips): { kubectl+: { fips: fips } },
    // **Note:** This function merges passed data with existing values
    withFipsMixin(fips): { kubectl+: { fips+: fips } },
    withImage(image): { kubectl+: { image: image } },
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { kubectl+: { image+: image } },
    withResources(resources): { kubectl+: { resources: resources } },
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { kubectl+: { resources+: resources } },
  },
  // Transforms each element using the function f.
  mapExtraDeploy(f): { extraDeploy: std.map(f, super.extraDeploy) },
  master: {
    containerPorts: {
      // Container port to open on Redis(R) master nodes
      //
      // Default: `6379`
      withRedis(redis): { master+: { containerPorts+: { redis: redis } } },
    },
    containerSecurityContext: {
      capabilities: {
        // Transforms each element using the function f.
        mapDrop(f): { master+: { containerSecurityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } },
        // Set Redis(R) master containers' Security Context capabilities to drop
        withDrop(drop): { master+: { containerSecurityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } },
        // Set Redis(R) master containers' Security Context capabilities to drop
        //
        // **Note:** This function appends passed data to existing values
        withDropMixin(drop): { master+: { containerSecurityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } },
      },
      seccompProfile: {
        // Set Redis(R) master containers' Security Context seccompProfile
        //
        // Default: `"RuntimeDefault"`
        withType(type): { master+: { containerSecurityContext+: { seccompProfile+: { type: type } } } },
      },
      // Is it possible to escalate Redis(R) pod(s) privileges
      //
      // Default: `false`
      withAllowPrivilegeEscalation(allowPrivilegeEscalation): { master+: { containerSecurityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } },
      withCapabilities(capabilities): { master+: { containerSecurityContext+: { capabilities: capabilities } } },
      // **Note:** This function merges passed data with existing values
      withCapabilitiesMixin(capabilities): { master+: { containerSecurityContext+: { capabilities+: capabilities } } },
      // Enabled Redis(R) master containers' Security Context
      //
      // Default: `true`
      withEnabled(enabled): { master+: { containerSecurityContext+: { enabled: enabled } } },
      // Set container's Security Context read-only root filesystem
      //
      // Default: `true`
      withReadOnlyRootFilesystem(readOnlyRootFilesystem): { master+: { containerSecurityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } } },
      // Set Redis(R) master containers' Security Context runAsGroup
      //
      // Default: `1001`
      withRunAsGroup(runAsGroup): { master+: { containerSecurityContext+: { runAsGroup: runAsGroup } } },
      // Set Redis(R) master containers' Security Context runAsNonRoot
      //
      // Default: `true`
      withRunAsNonRoot(runAsNonRoot): { master+: { containerSecurityContext+: { runAsNonRoot: runAsNonRoot } } },
      // Set Redis(R) master containers' Security Context runAsUser
      //
      // Default: `1001`
      withRunAsUser(runAsUser): { master+: { containerSecurityContext+: { runAsUser: runAsUser } } },
      // [object,nullable] Set SELinux options in container
      withSeLinuxOptions(seLinuxOptions): { master+: { containerSecurityContext+: { seLinuxOptions: seLinuxOptions } } },
      // [object,nullable] Set SELinux options in container
      //
      // **Note:** This function merges passed data with existing values
      withSeLinuxOptionsMixin(seLinuxOptions): { master+: { containerSecurityContext+: { seLinuxOptions+: seLinuxOptions } } },
      withSeccompProfile(seccompProfile): { master+: { containerSecurityContext+: { seccompProfile: seccompProfile } } },
      // **Note:** This function merges passed data with existing values
      withSeccompProfileMixin(seccompProfile): { master+: { containerSecurityContext+: { seccompProfile+: seccompProfile } } },
    },
    fips: {
      // Configure OpenSSL FIPS mode: '', 'restricted', 'relaxed', 'off'. If empty (""), 'global.defaultFips' would be used
      //
      // Default: `""`
      withOpenssl(openssl): { master+: { fips+: { openssl: openssl } } },
    },
    livenessProbe: {
      // Enable livenessProbe on Redis(R) master nodes
      //
      // Default: `true`
      withEnabled(enabled): { master+: { livenessProbe+: { enabled: enabled } } },
      // Failure threshold for livenessProbe
      //
      // Default: `5`
      withFailureThreshold(failureThreshold): { master+: { livenessProbe+: { failureThreshold: failureThreshold } } },
      // Initial delay seconds for livenessProbe
      //
      // Default: `20`
      withInitialDelaySeconds(initialDelaySeconds): { master+: { livenessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // Period seconds for livenessProbe
      //
      // Default: `5`
      withPeriodSeconds(periodSeconds): { master+: { livenessProbe+: { periodSeconds: periodSeconds } } },
      // Success threshold for livenessProbe
      //
      // Default: `1`
      withSuccessThreshold(successThreshold): { master+: { livenessProbe+: { successThreshold: successThreshold } } },
      // Timeout seconds for livenessProbe
      //
      // Default: `5`
      withTimeoutSeconds(timeoutSeconds): { master+: { livenessProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    // Transforms each element using the function f.
    mapArgs(f): { master+: { args: std.map(f, super.args) } },
    // Transforms each element using the function f.
    mapCommand(f): { master+: { command: std.map(f, super.command) } },
    // Transforms each element using the function f.
    mapDisableCommands(f): { master+: { disableCommands: std.map(f, super.disableCommands) } },
    // Transforms each element using the function f.
    mapExtraEnvVars(f): { master+: { extraEnvVars: std.map(f, super.extraEnvVars) } },
    // Transforms each element using the function f.
    mapExtraFlags(f): { master+: { extraFlags: std.map(f, super.extraFlags) } },
    // Transforms each element using the function f.
    mapExtraVolumeMounts(f): { master+: { extraVolumeMounts: std.map(f, super.extraVolumeMounts) } },
    // Transforms each element using the function f.
    mapExtraVolumes(f): { master+: { extraVolumes: std.map(f, super.extraVolumes) } },
    // Transforms each element using the function f.
    mapHostAliases(f): { master+: { hostAliases: std.map(f, super.hostAliases) } },
    // Transforms each element using the function f.
    mapInitContainers(f): { master+: { initContainers: std.map(f, super.initContainers) } },
    // Transforms each element using the function f.
    mapPreExecCmds(f): { master+: { preExecCmds: std.map(f, super.preExecCmds) } },
    // Transforms each element using the function f.
    mapSidecars(f): { master+: { sidecars: std.map(f, super.sidecars) } },
    // Transforms each element using the function f.
    mapTolerations(f): { master+: { tolerations: std.map(f, super.tolerations) } },
    // Transforms each element using the function f.
    mapTopologySpreadConstraints(f): { master+: { topologySpreadConstraints: std.map(f, super.topologySpreadConstraints) } },
    nodeAffinityPreset: {
      // Transforms each element using the function f.
      mapValues(f): { master+: { nodeAffinityPreset+: { values: std.map(f, super.values) } } },
      // Node label key to match. Ignored if `master.affinity` is set
      //
      // Default: `""`
      withKey(key): { master+: { nodeAffinityPreset+: { key: key } } },
      // Node affinity preset type. Ignored if `master.affinity` is set. Allowed values: `soft` or `hard`
      //
      // Default: `""`
      withType(type): { master+: { nodeAffinityPreset+: { type: type } } },
      // Node label values to match. Ignored if `master.affinity` is set
      withValues(values): { master+: { nodeAffinityPreset+: { values: if std.isArray(v=values) then values else [values] } } },
      // Node label values to match. Ignored if `master.affinity` is set
      //
      // **Note:** This function appends passed data to existing values
      withValuesMixin(values): { master+: { nodeAffinityPreset+: { values+: if std.isArray(v=values) then values else [values] } } },
    },
    pdb: {
      // Enable/disable a Pod Disruption Budget creation
      //
      // Default: `true`
      withCreate(create): { master+: { pdb+: { create: create } } },
      // [object] Maximum number/percentage of pods that may be made unavailable. Defaults to `1` if both `master.pdb.minAvailable` and `master.pdb.maxUnavailable` are empty.
      //
      // Default: `""`
      withMaxUnavailable(maxUnavailable): { master+: { pdb+: { maxUnavailable: maxUnavailable } } },
      // [object] Minimum number/percentage of pods that should remain scheduled
      //
      // Default: `""`
      withMinAvailable(minAvailable): { master+: { pdb+: { minAvailable: minAvailable } } },
    },
    persistence: {
      // Transforms each element using the function f.
      mapAccessModes(f): { master+: { persistence+: { accessModes: std.map(f, super.accessModes) } } },
      // Persistent Volume access modes
      withAccessModes(accessModes): { master+: { persistence+: { accessModes: if std.isArray(v=accessModes) then accessModes else [accessModes] } } },
      // Persistent Volume access modes
      //
      // **Note:** This function appends passed data to existing values
      withAccessModesMixin(accessModes): { master+: { persistence+: { accessModes+: if std.isArray(v=accessModes) then accessModes else [accessModes] } } },
      // Additional custom annotations for the PVC
      withAnnotations(annotations): { master+: { persistence+: { annotations: annotations } } },
      // Additional custom annotations for the PVC
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { master+: { persistence+: { annotations+: annotations } } },
      // Custom PVC data source
      withDataSource(dataSource): { master+: { persistence+: { dataSource: dataSource } } },
      // Custom PVC data source
      //
      // **Note:** This function merges passed data with existing values
      withDataSourceMixin(dataSource): { master+: { persistence+: { dataSource+: dataSource } } },
      // Enable persistence on Redis(R) master nodes using Persistent Volume Claims
      //
      // Default: `true`
      withEnabled(enabled): { master+: { persistence+: { enabled: enabled } } },
      // Use a existing PVC which must be created manually before bound
      //
      // Default: `""`
      withExistingClaim(existingClaim): { master+: { persistence+: { existingClaim: existingClaim } } },
      // Additional custom labels for the PVC
      withLabels(labels): { master+: { persistence+: { labels: labels } } },
      // Additional custom labels for the PVC
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { master+: { persistence+: { labels+: labels } } },
      // Provide a medium for `emptyDir` volumes.
      //
      // Default: `""`
      withMedium(medium): { master+: { persistence+: { medium: medium } } },
      // The path the volume will be mounted at on Redis(R) master containers
      //
      // Default: `"/data"`
      withPath(path): { master+: { persistence+: { path: path } } },
      // Additional labels to match for the PVC
      withSelector(selector): { master+: { persistence+: { selector: selector } } },
      // Additional labels to match for the PVC
      //
      // **Note:** This function merges passed data with existing values
      withSelectorMixin(selector): { master+: { persistence+: { selector+: selector } } },
      // Persistent Volume size
      //
      // Default: `"8Gi"`
      withSize(size): { master+: { persistence+: { size: size } } },
      // Set this to enable a size limit for `emptyDir` volumes.
      //
      // Default: `""`
      withSizeLimit(sizeLimit): { master+: { persistence+: { sizeLimit: sizeLimit } } },
      // Persistent Volume storage class
      //
      // Default: `""`
      withStorageClass(storageClass): { master+: { persistence+: { storageClass: storageClass } } },
      // The subdirectory of the volume to mount on Redis(R) master containers
      //
      // Default: `""`
      withSubPath(subPath): { master+: { persistence+: { subPath: subPath } } },
      // Used to construct the subPath subdirectory of the volume to mount on Redis(R) master containers
      //
      // Default: `""`
      withSubPathExpr(subPathExpr): { master+: { persistence+: { subPathExpr: subPathExpr } } },
    },
    persistentVolumeClaimRetentionPolicy: {
      // Controls if and how PVCs are deleted during the lifecycle of a StatefulSet
      //
      // Default: `false`
      withEnabled(enabled): { master+: { persistentVolumeClaimRetentionPolicy+: { enabled: enabled } } },
      // Volume retention behavior that applies when the StatefulSet is deleted
      //
      // Default: `"Retain"`
      withWhenDeleted(whenDeleted): { master+: { persistentVolumeClaimRetentionPolicy+: { whenDeleted: whenDeleted } } },
      // Volume retention behavior when the replica count of the StatefulSet is reduced
      //
      // Default: `"Retain"`
      withWhenScaled(whenScaled): { master+: { persistentVolumeClaimRetentionPolicy+: { whenScaled: whenScaled } } },
    },
    podSecurityContext: {
      // Transforms each element using the function f.
      mapSupplementalGroups(f): { master+: { podSecurityContext+: { supplementalGroups: std.map(f, super.supplementalGroups) } } },
      // Transforms each element using the function f.
      mapSysctls(f): { master+: { podSecurityContext+: { sysctls: std.map(f, super.sysctls) } } },
      // Enabled Redis(R) master pods' Security Context
      //
      // Default: `true`
      withEnabled(enabled): { master+: { podSecurityContext+: { enabled: enabled } } },
      // Set Redis(R) master pod's Security Context fsGroup
      //
      // Default: `1001`
      withFsGroup(fsGroup): { master+: { podSecurityContext+: { fsGroup: fsGroup } } },
      // Set filesystem group change policy
      //
      // Default: `"Always"`
      withFsGroupChangePolicy(fsGroupChangePolicy): { master+: { podSecurityContext+: { fsGroupChangePolicy: fsGroupChangePolicy } } },
      // Set filesystem extra groups
      withSupplementalGroups(supplementalGroups): { master+: { podSecurityContext+: { supplementalGroups: if std.isArray(v=supplementalGroups) then supplementalGroups else [supplementalGroups] } } },
      // Set filesystem extra groups
      //
      // **Note:** This function appends passed data to existing values
      withSupplementalGroupsMixin(supplementalGroups): { master+: { podSecurityContext+: { supplementalGroups+: if std.isArray(v=supplementalGroups) then supplementalGroups else [supplementalGroups] } } },
      // Set kernel settings using the sysctl interface
      withSysctls(sysctls): { master+: { podSecurityContext+: { sysctls: if std.isArray(v=sysctls) then sysctls else [sysctls] } } },
      // Set kernel settings using the sysctl interface
      //
      // **Note:** This function appends passed data to existing values
      withSysctlsMixin(sysctls): { master+: { podSecurityContext+: { sysctls+: if std.isArray(v=sysctls) then sysctls else [sysctls] } } },
    },
    readinessProbe: {
      // Enable readinessProbe on Redis(R) master nodes
      //
      // Default: `true`
      withEnabled(enabled): { master+: { readinessProbe+: { enabled: enabled } } },
      // Failure threshold for readinessProbe
      //
      // Default: `5`
      withFailureThreshold(failureThreshold): { master+: { readinessProbe+: { failureThreshold: failureThreshold } } },
      // Initial delay seconds for readinessProbe
      //
      // Default: `20`
      withInitialDelaySeconds(initialDelaySeconds): { master+: { readinessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // Period seconds for readinessProbe
      //
      // Default: `5`
      withPeriodSeconds(periodSeconds): { master+: { readinessProbe+: { periodSeconds: periodSeconds } } },
      // Success threshold for readinessProbe
      //
      // Default: `1`
      withSuccessThreshold(successThreshold): { master+: { readinessProbe+: { successThreshold: successThreshold } } },
      // Timeout seconds for readinessProbe
      //
      // Default: `1`
      withTimeoutSeconds(timeoutSeconds): { master+: { readinessProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    service: {
      // Transforms each element using the function f.
      mapExternalIPs(f): { master+: { service+: { externalIPs: std.map(f, super.externalIPs) } } },
      // Transforms each element using the function f.
      mapExtraPorts(f): { master+: { service+: { extraPorts: std.map(f, super.extraPorts) } } },
      // Transforms each element using the function f.
      mapLoadBalancerSourceRanges(f): { master+: { service+: { loadBalancerSourceRanges: std.map(f, super.loadBalancerSourceRanges) } } },
      nodePorts: {
        // Node port for Redis(R) master
        //
        // Default: `""`
        withRedis(redis): { master+: { service+: { nodePorts+: { redis: redis } } } },
      },
      portNames: {
        // Redis(R) master service port name
        //
        // Default: `"tcp-redis"`
        withRedis(redis): { master+: { service+: { portNames+: { redis: redis } } } },
      },
      ports: {
        // Redis(R) master service port
        //
        // Default: `6379`
        withRedis(redis): { master+: { service+: { ports+: { redis: redis } } } },
      },
      // Additional custom annotations for Redis(R) master service
      withAnnotations(annotations): { master+: { service+: { annotations: annotations } } },
      // Additional custom annotations for Redis(R) master service
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { master+: { service+: { annotations+: annotations } } },
      // Redis(R) master service Cluster IP
      //
      // Default: `""`
      withClusterIP(clusterIP): { master+: { service+: { clusterIP: clusterIP } } },
      // Redis(R) master service External IPs
      withExternalIPs(externalIPs): { master+: { service+: { externalIPs: if std.isArray(v=externalIPs) then externalIPs else [externalIPs] } } },
      // Redis(R) master service External IPs
      //
      // **Note:** This function appends passed data to existing values
      withExternalIPsMixin(externalIPs): { master+: { service+: { externalIPs+: if std.isArray(v=externalIPs) then externalIPs else [externalIPs] } } },
      // Redis(R) master service external traffic policy
      //
      // Default: `"Cluster"`
      withExternalTrafficPolicy(externalTrafficPolicy): { master+: { service+: { externalTrafficPolicy: externalTrafficPolicy } } },
      // Extra ports to expose (normally used with the `sidecar` value)
      withExtraPorts(extraPorts): { master+: { service+: { extraPorts: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] } } },
      // Extra ports to expose (normally used with the `sidecar` value)
      //
      // **Note:** This function appends passed data to existing values
      withExtraPortsMixin(extraPorts): { master+: { service+: { extraPorts+: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] } } },
      // Redis(R) master service internal traffic policy (requires Kubernetes v1.22 or greater to be usable)
      //
      // Default: `"Cluster"`
      withInternalTrafficPolicy(internalTrafficPolicy): { master+: { service+: { internalTrafficPolicy: internalTrafficPolicy } } },
      // master service Load Balancer class if service type is `LoadBalancer` (optional, cloud specific)
      //
      // Default: `""`
      withLoadBalancerClass(loadBalancerClass): { master+: { service+: { loadBalancerClass: loadBalancerClass } } },
      // Redis(R) master service Load Balancer IP
      //
      // Default: `""`
      withLoadBalancerIP(loadBalancerIP): { master+: { service+: { loadBalancerIP: loadBalancerIP } } },
      // Redis(R) master service Load Balancer sources
      withLoadBalancerSourceRanges(loadBalancerSourceRanges): { master+: { service+: { loadBalancerSourceRanges: if std.isArray(v=loadBalancerSourceRanges) then loadBalancerSourceRanges else [loadBalancerSourceRanges] } } },
      // Redis(R) master service Load Balancer sources
      //
      // **Note:** This function appends passed data to existing values
      withLoadBalancerSourceRangesMixin(loadBalancerSourceRanges): { master+: { service+: { loadBalancerSourceRanges+: if std.isArray(v=loadBalancerSourceRanges) then loadBalancerSourceRanges else [loadBalancerSourceRanges] } } },
      withNodePorts(nodePorts): { master+: { service+: { nodePorts: nodePorts } } },
      // **Note:** This function merges passed data with existing values
      withNodePortsMixin(nodePorts): { master+: { service+: { nodePorts+: nodePorts } } },
      withPortNames(portNames): { master+: { service+: { portNames: portNames } } },
      // **Note:** This function merges passed data with existing values
      withPortNamesMixin(portNames): { master+: { service+: { portNames+: portNames } } },
      withPorts(ports): { master+: { service+: { ports: ports } } },
      // **Note:** This function merges passed data with existing values
      withPortsMixin(ports): { master+: { service+: { ports+: ports } } },
      // Session Affinity for Kubernetes service, can be "None" or "ClientIP"
      //
      // Default: `"None"`
      withSessionAffinity(sessionAffinity): { master+: { service+: { sessionAffinity: sessionAffinity } } },
      // Additional settings for the sessionAffinity. Ignored if `master.service.sessionAffinity` is `None`
      withSessionAffinityConfig(sessionAffinityConfig): { master+: { service+: { sessionAffinityConfig: sessionAffinityConfig } } },
      // Additional settings for the sessionAffinity. Ignored if `master.service.sessionAffinity` is `None`
      //
      // **Note:** This function merges passed data with existing values
      withSessionAffinityConfigMixin(sessionAffinityConfig): { master+: { service+: { sessionAffinityConfig+: sessionAffinityConfig } } },
      // Redis(R) master service type
      //
      // Default: `"ClusterIP"`
      withType(type): { master+: { service+: { type: type } } },
    },
    serviceAccount: {
      // Additional custom annotations for the ServiceAccount
      withAnnotations(annotations): { master+: { serviceAccount+: { annotations: annotations } } },
      // Additional custom annotations for the ServiceAccount
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { master+: { serviceAccount+: { annotations+: annotations } } },
      // Whether to auto mount the service account token
      //
      // Default: `false`
      withAutomountServiceAccountToken(automountServiceAccountToken): { master+: { serviceAccount+: { automountServiceAccountToken: automountServiceAccountToken } } },
      // Specifies whether a ServiceAccount should be created
      //
      // Default: `true`
      withCreate(create): { master+: { serviceAccount+: { create: create } } },
      // The name of the ServiceAccount to use.
      //
      // Default: `""`
      withName(name): { master+: { serviceAccount+: { name: name } } },
    },
    startupProbe: {
      // Enable startupProbe on Redis(R) master nodes
      //
      // Default: `false`
      withEnabled(enabled): { master+: { startupProbe+: { enabled: enabled } } },
      // Failure threshold for startupProbe
      //
      // Default: `5`
      withFailureThreshold(failureThreshold): { master+: { startupProbe+: { failureThreshold: failureThreshold } } },
      // Initial delay seconds for startupProbe
      //
      // Default: `20`
      withInitialDelaySeconds(initialDelaySeconds): { master+: { startupProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // Period seconds for startupProbe
      //
      // Default: `5`
      withPeriodSeconds(periodSeconds): { master+: { startupProbe+: { periodSeconds: periodSeconds } } },
      // Success threshold for startupProbe
      //
      // Default: `1`
      withSuccessThreshold(successThreshold): { master+: { startupProbe+: { successThreshold: successThreshold } } },
      // Timeout seconds for startupProbe
      //
      // Default: `5`
      withTimeoutSeconds(timeoutSeconds): { master+: { startupProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    updateStrategy: {
      // Redis(R) master statefulset strategy type
      //
      // Default: `"RollingUpdate"`
      withType(type): { master+: { updateStrategy+: { type: type } } },
    },
    // Affinity for Redis(R) master pods assignment
    withAffinity(affinity): { master+: { affinity: affinity } },
    // Affinity for Redis(R) master pods assignment
    //
    // **Note:** This function merges passed data with existing values
    withAffinityMixin(affinity): { master+: { affinity+: affinity } },
    // Additional custom annotations for Redis(R) Master resource
    withAnnotations(annotations): { master+: { annotations: annotations } },
    // Additional custom annotations for Redis(R) Master resource
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { master+: { annotations+: annotations } },
    // Override default container args (useful when using custom images)
    withArgs(args): { master+: { args: if std.isArray(v=args) then args else [args] } },
    // Override default container args (useful when using custom images)
    //
    // **Note:** This function appends passed data to existing values
    withArgsMixin(args): { master+: { args+: if std.isArray(v=args) then args else [args] } },
    // Mount Service Account token in pod
    //
    // Default: `false`
    withAutomountServiceAccountToken(automountServiceAccountToken): { master+: { automountServiceAccountToken: automountServiceAccountToken } },
    // Override default container command (useful when using custom images)
    withCommand(command): { master+: { command: if std.isArray(v=command) then command else [command] } },
    // Override default container command (useful when using custom images)
    //
    // **Note:** This function appends passed data to existing values
    withCommandMixin(command): { master+: { command+: if std.isArray(v=command) then command else [command] } },
    // Configuration for Redis(R) master nodes
    //
    // Default: `""`
    withConfiguration(configuration): { master+: { configuration: configuration } },
    withContainerPorts(containerPorts): { master+: { containerPorts: containerPorts } },
    // **Note:** This function merges passed data with existing values
    withContainerPortsMixin(containerPorts): { master+: { containerPorts+: containerPorts } },
    withContainerSecurityContext(containerSecurityContext): { master+: { containerSecurityContext: containerSecurityContext } },
    // **Note:** This function merges passed data with existing values
    withContainerSecurityContextMixin(containerSecurityContext): { master+: { containerSecurityContext+: containerSecurityContext } },
    // Number of Redis(R) master instances to deploy (experimental, requires additional configuration)
    //
    // Default: `1`
    withCount(count): { master+: { count: count } },
    // Custom livenessProbe that overrides the default one
    withCustomLivenessProbe(customLivenessProbe): { master+: { customLivenessProbe: customLivenessProbe } },
    // Custom livenessProbe that overrides the default one
    //
    // **Note:** This function merges passed data with existing values
    withCustomLivenessProbeMixin(customLivenessProbe): { master+: { customLivenessProbe+: customLivenessProbe } },
    // Custom readinessProbe that overrides the default one
    withCustomReadinessProbe(customReadinessProbe): { master+: { customReadinessProbe: customReadinessProbe } },
    // Custom readinessProbe that overrides the default one
    //
    // **Note:** This function merges passed data with existing values
    withCustomReadinessProbeMixin(customReadinessProbe): { master+: { customReadinessProbe+: customReadinessProbe } },
    // Custom startupProbe that overrides the default one
    withCustomStartupProbe(customStartupProbe): { master+: { customStartupProbe: customStartupProbe } },
    // Custom startupProbe that overrides the default one
    //
    // **Note:** This function merges passed data with existing values
    withCustomStartupProbeMixin(customStartupProbe): { master+: { customStartupProbe+: customStartupProbe } },
    // Array with Redis(R) commands to disable on master nodes
    withDisableCommands(disableCommands): { master+: { disableCommands: if std.isArray(v=disableCommands) then disableCommands else [disableCommands] } },
    // Array with Redis(R) commands to disable on master nodes
    //
    // **Note:** This function appends passed data to existing values
    withDisableCommandsMixin(disableCommands): { master+: { disableCommands+: if std.isArray(v=disableCommands) then disableCommands else [disableCommands] } },
    // DNS Configuration for Redis(R) master pod
    withDnsConfig(dnsConfig): { master+: { dnsConfig: dnsConfig } },
    // DNS Configuration for Redis(R) master pod
    //
    // **Note:** This function merges passed data with existing values
    withDnsConfigMixin(dnsConfig): { master+: { dnsConfig+: dnsConfig } },
    // DNS Policy for Redis(R) master pod
    //
    // Default: `""`
    withDnsPolicy(dnsPolicy): { master+: { dnsPolicy: dnsPolicy } },
    // Whether information about services should be injected into pod's environment variable
    //
    // Default: `true`
    withEnableServiceLinks(enableServiceLinks): { master+: { enableServiceLinks: enableServiceLinks } },
    // Array with extra environment variables to add to Redis(R) master nodes
    withExtraEnvVars(extraEnvVars): { master+: { extraEnvVars: if std.isArray(v=extraEnvVars) then extraEnvVars else [extraEnvVars] } },
    // Name of existing ConfigMap containing extra env vars for Redis(R) master nodes
    //
    // Default: `""`
    withExtraEnvVarsCM(extraEnvVarsCM): { master+: { extraEnvVarsCM: extraEnvVarsCM } },
    // Array with extra environment variables to add to Redis(R) master nodes
    //
    // **Note:** This function appends passed data to existing values
    withExtraEnvVarsMixin(extraEnvVars): { master+: { extraEnvVars+: if std.isArray(v=extraEnvVars) then extraEnvVars else [extraEnvVars] } },
    // Name of existing Secret containing extra env vars for Redis(R) master nodes
    //
    // Default: `""`
    withExtraEnvVarsSecret(extraEnvVarsSecret): { master+: { extraEnvVarsSecret: extraEnvVarsSecret } },
    // Array with additional command line flags for Redis(R) master
    withExtraFlags(extraFlags): { master+: { extraFlags: if std.isArray(v=extraFlags) then extraFlags else [extraFlags] } },
    // Array with additional command line flags for Redis(R) master
    //
    // **Note:** This function appends passed data to existing values
    withExtraFlagsMixin(extraFlags): { master+: { extraFlags+: if std.isArray(v=extraFlags) then extraFlags else [extraFlags] } },
    // Optionally specify extra PodSpec for the Redis(R) master pod(s)
    withExtraPodSpec(extraPodSpec): { master+: { extraPodSpec: extraPodSpec } },
    // Optionally specify extra PodSpec for the Redis(R) master pod(s)
    //
    // **Note:** This function merges passed data with existing values
    withExtraPodSpecMixin(extraPodSpec): { master+: { extraPodSpec+: extraPodSpec } },
    // Optionally specify extra list of additional volumeMounts for the Redis(R) master container(s)
    withExtraVolumeMounts(extraVolumeMounts): { master+: { extraVolumeMounts: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // Optionally specify extra list of additional volumeMounts for the Redis(R) master container(s)
    //
    // **Note:** This function appends passed data to existing values
    withExtraVolumeMountsMixin(extraVolumeMounts): { master+: { extraVolumeMounts+: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // Optionally specify extra list of additional volumes for the Redis(R) master pod(s)
    withExtraVolumes(extraVolumes): { master+: { extraVolumes: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // Optionally specify extra list of additional volumes for the Redis(R) master pod(s)
    //
    // **Note:** This function appends passed data to existing values
    withExtraVolumesMixin(extraVolumes): { master+: { extraVolumes+: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    withFips(fips): { master+: { fips: fips } },
    // **Note:** This function merges passed data with existing values
    withFipsMixin(fips): { master+: { fips+: fips } },
    // Redis(R) master pods host aliases
    withHostAliases(hostAliases): { master+: { hostAliases: if std.isArray(v=hostAliases) then hostAliases else [hostAliases] } },
    // Redis(R) master pods host aliases
    //
    // **Note:** This function appends passed data to existing values
    withHostAliasesMixin(hostAliases): { master+: { hostAliases+: if std.isArray(v=hostAliases) then hostAliases else [hostAliases] } },
    // Add additional init containers to the Redis(R) master pod(s)
    withInitContainers(initContainers): { master+: { initContainers: if std.isArray(v=initContainers) then initContainers else [initContainers] } },
    // Add additional init containers to the Redis(R) master pod(s)
    //
    // **Note:** This function appends passed data to existing values
    withInitContainersMixin(initContainers): { master+: { initContainers+: if std.isArray(v=initContainers) then initContainers else [initContainers] } },
    // Use either Deployment, StatefulSet (default) or DaemonSet
    //
    // Default: `"StatefulSet"`
    withKind(kind): { master+: { kind: kind } },
    // for the Redis(R) master container(s) to automate configuration before or after startup
    withLifecycleHooks(lifecycleHooks): { master+: { lifecycleHooks: lifecycleHooks } },
    // for the Redis(R) master container(s) to automate configuration before or after startup
    //
    // **Note:** This function merges passed data with existing values
    withLifecycleHooksMixin(lifecycleHooks): { master+: { lifecycleHooks+: lifecycleHooks } },
    withLivenessProbe(livenessProbe): { master+: { livenessProbe: livenessProbe } },
    // **Note:** This function merges passed data with existing values
    withLivenessProbeMixin(livenessProbe): { master+: { livenessProbe+: livenessProbe } },
    // How many seconds a pod needs to be ready before killing the next, during update
    //
    // Default: `0`
    withMinReadySeconds(minReadySeconds): { master+: { minReadySeconds: minReadySeconds } },
    withNodeAffinityPreset(nodeAffinityPreset): { master+: { nodeAffinityPreset: nodeAffinityPreset } },
    // **Note:** This function merges passed data with existing values
    withNodeAffinityPresetMixin(nodeAffinityPreset): { master+: { nodeAffinityPreset+: nodeAffinityPreset } },
    // Node labels for Redis(R) master pods assignment
    withNodeSelector(nodeSelector): { master+: { nodeSelector: nodeSelector } },
    // Node labels for Redis(R) master pods assignment
    //
    // **Note:** This function merges passed data with existing values
    withNodeSelectorMixin(nodeSelector): { master+: { nodeSelector+: nodeSelector } },
    withPdb(pdb): { master+: { pdb: pdb } },
    // **Note:** This function merges passed data with existing values
    withPdbMixin(pdb): { master+: { pdb+: pdb } },
    withPersistence(persistence): { master+: { persistence: persistence } },
    // **Note:** This function merges passed data with existing values
    withPersistenceMixin(persistence): { master+: { persistence+: persistence } },
    withPersistentVolumeClaimRetentionPolicy(persistentVolumeClaimRetentionPolicy): { master+: { persistentVolumeClaimRetentionPolicy: persistentVolumeClaimRetentionPolicy } },
    // **Note:** This function merges passed data with existing values
    withPersistentVolumeClaimRetentionPolicyMixin(persistentVolumeClaimRetentionPolicy): { master+: { persistentVolumeClaimRetentionPolicy+: persistentVolumeClaimRetentionPolicy } },
    // Pod affinity preset. Ignored if `master.affinity` is set. Allowed values: `soft` or `hard`
    //
    // Default: `""`
    withPodAffinityPreset(podAffinityPreset): { master+: { podAffinityPreset: podAffinityPreset } },
    // Annotations for Redis(R) master pods
    withPodAnnotations(podAnnotations): { master+: { podAnnotations: podAnnotations } },
    // Annotations for Redis(R) master pods
    //
    // **Note:** This function merges passed data with existing values
    withPodAnnotationsMixin(podAnnotations): { master+: { podAnnotations+: podAnnotations } },
    // Pod anti-affinity preset. Ignored if `master.affinity` is set. Allowed values: `soft` or `hard`
    //
    // Default: `"soft"`
    withPodAntiAffinityPreset(podAntiAffinityPreset): { master+: { podAntiAffinityPreset: podAntiAffinityPreset } },
    // Extra labels for Redis(R) master pods
    withPodLabels(podLabels): { master+: { podLabels: podLabels } },
    // Extra labels for Redis(R) master pods
    //
    // **Note:** This function merges passed data with existing values
    withPodLabelsMixin(podLabels): { master+: { podLabels+: podLabels } },
    withPodSecurityContext(podSecurityContext): { master+: { podSecurityContext: podSecurityContext } },
    // **Note:** This function merges passed data with existing values
    withPodSecurityContextMixin(podSecurityContext): { master+: { podSecurityContext+: podSecurityContext } },
    // Additional commands to run prior to starting Redis(R) master
    withPreExecCmds(preExecCmds): { master+: { preExecCmds: if std.isArray(v=preExecCmds) then preExecCmds else [preExecCmds] } },
    // Additional commands to run prior to starting Redis(R) master
    //
    // **Note:** This function appends passed data to existing values
    withPreExecCmdsMixin(preExecCmds): { master+: { preExecCmds+: if std.isArray(v=preExecCmds) then preExecCmds else [preExecCmds] } },
    // Redis(R) master pods' priorityClassName
    //
    // Default: `""`
    withPriorityClassName(priorityClassName): { master+: { priorityClassName: priorityClassName } },
    withReadinessProbe(readinessProbe): { master+: { readinessProbe: readinessProbe } },
    // **Note:** This function merges passed data with existing values
    withReadinessProbeMixin(readinessProbe): { master+: { readinessProbe+: readinessProbe } },
    // Set container requests and limits for different resources like CPU or memory (essential for production workloads)
    withResources(resources): { master+: { resources: resources } },
    // Set container requests and limits for different resources like CPU or memory (essential for production workloads)
    //
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { master+: { resources+: resources } },
    // Set container resources according to one common preset (allowed values: none, nano, micro, small, medium, large, xlarge, 2xlarge). This is ignored if master.resources is set (master.resources is recommended for production).
    //
    // Default: `"nano"`
    withResourcesPreset(resourcesPreset): { master+: { resourcesPreset: resourcesPreset } },
    // The number of old history to retain to allow rollback
    //
    // Default: `10`
    withRevisionHistoryLimit(revisionHistoryLimit): { master+: { revisionHistoryLimit: revisionHistoryLimit } },
    // Name of the runtime class to be used by master pod(s)
    //
    // Default: `""`
    withRuntimeClassName(runtimeClassName): { master+: { runtimeClassName: runtimeClassName } },
    // Alternate scheduler for Redis(R) master pods
    //
    // Default: `""`
    withSchedulerName(schedulerName): { master+: { schedulerName: schedulerName } },
    withService(service): { master+: { service: service } },
    withServiceAccount(serviceAccount): { master+: { serviceAccount: serviceAccount } },
    // **Note:** This function merges passed data with existing values
    withServiceAccountMixin(serviceAccount): { master+: { serviceAccount+: serviceAccount } },
    // **Note:** This function merges passed data with existing values
    withServiceMixin(service): { master+: { service+: service } },
    // Share a single process namespace between all of the containers in Redis(R) master pods
    //
    // Default: `false`
    withShareProcessNamespace(shareProcessNamespace): { master+: { shareProcessNamespace: shareProcessNamespace } },
    // Add additional sidecar containers to the Redis(R) master pod(s)
    withSidecars(sidecars): { master+: { sidecars: if std.isArray(v=sidecars) then sidecars else [sidecars] } },
    // Add additional sidecar containers to the Redis(R) master pod(s)
    //
    // **Note:** This function appends passed data to existing values
    withSidecarsMixin(sidecars): { master+: { sidecars+: if std.isArray(v=sidecars) then sidecars else [sidecars] } },
    withStartupProbe(startupProbe): { master+: { startupProbe: startupProbe } },
    // **Note:** This function merges passed data with existing values
    withStartupProbeMixin(startupProbe): { master+: { startupProbe+: startupProbe } },
    // Integer setting the termination grace period for the redis-master pods
    //
    // Default: `30`
    withTerminationGracePeriodSeconds(terminationGracePeriodSeconds): { master+: { terminationGracePeriodSeconds: terminationGracePeriodSeconds } },
    // Tolerations for Redis(R) master pods assignment
    withTolerations(tolerations): { master+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // Tolerations for Redis(R) master pods assignment
    //
    // **Note:** This function appends passed data to existing values
    withTolerationsMixin(tolerations): { master+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // Spread Constraints for Redis(R) master pod assignment
    withTopologySpreadConstraints(topologySpreadConstraints): { master+: { topologySpreadConstraints: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] } },
    // Spread Constraints for Redis(R) master pod assignment
    //
    // **Note:** This function appends passed data to existing values
    withTopologySpreadConstraintsMixin(topologySpreadConstraints): { master+: { topologySpreadConstraints+: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] } },
    withUpdateStrategy(updateStrategy): { master+: { updateStrategy: updateStrategy } },
    // **Note:** This function merges passed data with existing values
    withUpdateStrategyMixin(updateStrategy): { master+: { updateStrategy+: updateStrategy } },
  },
  metrics: {
    containerPorts: {
      // Metrics HTTP container port
      //
      // Default: `9121`
      withHttp(http): { metrics+: { containerPorts+: { http: http } } },
    },
    containerSecurityContext: {
      capabilities: {
        // Transforms each element using the function f.
        mapDrop(f): { metrics+: { containerSecurityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } },
        // Set Redis(R) exporter containers' Security Context capabilities to drop
        withDrop(drop): { metrics+: { containerSecurityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } },
        // Set Redis(R) exporter containers' Security Context capabilities to drop
        //
        // **Note:** This function appends passed data to existing values
        withDropMixin(drop): { metrics+: { containerSecurityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } },
      },
      seccompProfile: {
        // Set Redis(R) exporter containers' Security Context seccompProfile
        //
        // Default: `"RuntimeDefault"`
        withType(type): { metrics+: { containerSecurityContext+: { seccompProfile+: { type: type } } } },
      },
      // Set Redis(R) exporter containers' Security Context allowPrivilegeEscalation
      //
      // Default: `false`
      withAllowPrivilegeEscalation(allowPrivilegeEscalation): { metrics+: { containerSecurityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } },
      withCapabilities(capabilities): { metrics+: { containerSecurityContext+: { capabilities: capabilities } } },
      // **Note:** This function merges passed data with existing values
      withCapabilitiesMixin(capabilities): { metrics+: { containerSecurityContext+: { capabilities+: capabilities } } },
      // Enabled Redis(R) exporter containers' Security Context
      //
      // Default: `true`
      withEnabled(enabled): { metrics+: { containerSecurityContext+: { enabled: enabled } } },
      // Set container's Security Context read-only root filesystem
      //
      // Default: `true`
      withReadOnlyRootFilesystem(readOnlyRootFilesystem): { metrics+: { containerSecurityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } } },
      // Set Redis(R) exporter containers' Security Context runAsGroup
      //
      // Default: `1001`
      withRunAsGroup(runAsGroup): { metrics+: { containerSecurityContext+: { runAsGroup: runAsGroup } } },
      // Set Redis(R) exporter containers' Security Context runAsNonRoot
      //
      // Default: `true`
      withRunAsNonRoot(runAsNonRoot): { metrics+: { containerSecurityContext+: { runAsNonRoot: runAsNonRoot } } },
      // Set Redis(R) exporter containers' Security Context runAsUser
      //
      // Default: `1001`
      withRunAsUser(runAsUser): { metrics+: { containerSecurityContext+: { runAsUser: runAsUser } } },
      // [object,nullable] Set SELinux options in container
      withSeLinuxOptions(seLinuxOptions): { metrics+: { containerSecurityContext+: { seLinuxOptions: seLinuxOptions } } },
      // [object,nullable] Set SELinux options in container
      //
      // **Note:** This function merges passed data with existing values
      withSeLinuxOptionsMixin(seLinuxOptions): { metrics+: { containerSecurityContext+: { seLinuxOptions+: seLinuxOptions } } },
      withSeccompProfile(seccompProfile): { metrics+: { containerSecurityContext+: { seccompProfile: seccompProfile } } },
      // **Note:** This function merges passed data with existing values
      withSeccompProfileMixin(seccompProfile): { metrics+: { containerSecurityContext+: { seccompProfile+: seccompProfile } } },
    },
    fips: {
      // Configure Golang FIPS mode: '', 'restricted', 'relaxed', 'off'. If empty (""), 'global.defaultFips' would be used
      //
      // Default: `"restricted"`
      withGolang(golang): { metrics+: { fips+: { golang: golang } } },
      // Configure OpenSSL FIPS mode: '', 'restricted', 'relaxed', 'off'. If empty (""), 'global.defaultFips' would be used
      //
      // Default: `""`
      withOpenssl(openssl): { metrics+: { fips+: { openssl: openssl } } },
    },
    image: {
      // Transforms each element using the function f.
      mapPullSecrets(f): { metrics+: { image+: { pullSecrets: std.map(f, super.pullSecrets) } } },
      // Redis(R) Exporter image digest in the way sha256:aa.... Please note this parameter, if set, will override the tag
      //
      // Default: `""`
      withDigest(digest): { metrics+: { image+: { digest: digest } } },
      // Redis(R) Exporter image pull policy
      //
      // Default: `"IfNotPresent"`
      withPullPolicy(pullPolicy): { metrics+: { image+: { pullPolicy: pullPolicy } } },
      // Redis(R) Exporter image pull secrets
      withPullSecrets(pullSecrets): { metrics+: { image+: { pullSecrets: if std.isArray(v=pullSecrets) then pullSecrets else [pullSecrets] } } },
      // Redis(R) Exporter image pull secrets
      //
      // **Note:** This function appends passed data to existing values
      withPullSecretsMixin(pullSecrets): { metrics+: { image+: { pullSecrets+: if std.isArray(v=pullSecrets) then pullSecrets else [pullSecrets] } } },
      // [default: REGISTRY_NAME] Redis(R) Exporter image registry
      //
      // Default: `"registry-1.docker.io"`
      withRegistry(registry): { metrics+: { image+: { registry: registry } } },
      // [default: REPOSITORY_NAME/redis-exporter] Redis(R) Exporter image repository
      //
      // Default: `"bitnami/redis-exporter"`
      withRepository(repository): { metrics+: { image+: { repository: repository } } },
      // Default: `"latest"`
      withTag(tag): { metrics+: { image+: { tag: tag } } },
    },
    livenessProbe: {
      // Enable livenessProbe on Redis(R) replicas nodes
      //
      // Default: `true`
      withEnabled(enabled): { metrics+: { livenessProbe+: { enabled: enabled } } },
      // Failure threshold for livenessProbe
      //
      // Default: `5`
      withFailureThreshold(failureThreshold): { metrics+: { livenessProbe+: { failureThreshold: failureThreshold } } },
      // Initial delay seconds for livenessProbe
      //
      // Default: `10`
      withInitialDelaySeconds(initialDelaySeconds): { metrics+: { livenessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // Period seconds for livenessProbe
      //
      // Default: `10`
      withPeriodSeconds(periodSeconds): { metrics+: { livenessProbe+: { periodSeconds: periodSeconds } } },
      // Success threshold for livenessProbe
      //
      // Default: `1`
      withSuccessThreshold(successThreshold): { metrics+: { livenessProbe+: { successThreshold: successThreshold } } },
      // Timeout seconds for livenessProbe
      //
      // Default: `5`
      withTimeoutSeconds(timeoutSeconds): { metrics+: { livenessProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    // Transforms each element using the function f.
    mapCommand(f): { metrics+: { command: std.map(f, super.command) } },
    // Transforms each element using the function f.
    mapExtraEnvVars(f): { metrics+: { extraEnvVars: std.map(f, super.extraEnvVars) } },
    // Transforms each element using the function f.
    mapExtraVolumeMounts(f): { metrics+: { extraVolumeMounts: std.map(f, super.extraVolumeMounts) } },
    // Transforms each element using the function f.
    mapExtraVolumes(f): { metrics+: { extraVolumes: std.map(f, super.extraVolumes) } },
    // [object] Annotations for Redis(R) exporter pods
    podAnnotations: {
      // Default: `"9121"`
      withPrometheusIoPort(prometheusIoPort): { metrics+: { podAnnotations+: { 'prometheus.io/port': prometheusIoPort } } },
      // Default: `"true"`
      withPrometheusIoScrape(prometheusIoScrape): { metrics+: { podAnnotations+: { 'prometheus.io/scrape': prometheusIoScrape } } },
    },
    podMonitor: {
      // Transforms each element using the function f.
      mapAdditionalEndpoints(f): { metrics+: { podMonitor+: { additionalEndpoints: std.map(f, super.additionalEndpoints) } } },
      // Transforms each element using the function f.
      mapMetricRelabelings(f): { metrics+: { podMonitor+: { metricRelabelings: std.map(f, super.metricRelabelings) } } },
      // Transforms each element using the function f.
      mapPodTargetLabels(f): { metrics+: { podMonitor+: { podTargetLabels: std.map(f, super.podTargetLabels) } } },
      // Transforms each element using the function f.
      mapRelabelings(f): { metrics+: { podMonitor+: { relabelings: std.map(f, super.relabelings) } } },
      // Transforms each element using the function f.
      mapRelabellings(f): { metrics+: { podMonitor+: { relabellings: std.map(f, super.relabellings) } } },
      // Additional endpoints to scrape (e.g sentinel)
      withAdditionalEndpoints(additionalEndpoints): { metrics+: { podMonitor+: { additionalEndpoints: if std.isArray(v=additionalEndpoints) then additionalEndpoints else [additionalEndpoints] } } },
      // Additional endpoints to scrape (e.g sentinel)
      //
      // **Note:** This function appends passed data to existing values
      withAdditionalEndpointsMixin(additionalEndpoints): { metrics+: { podMonitor+: { additionalEndpoints+: if std.isArray(v=additionalEndpoints) then additionalEndpoints else [additionalEndpoints] } } },
      // Additional labels that can be used so PodMonitor resource(s) can be discovered by Prometheus
      withAdditionalLabels(additionalLabels): { metrics+: { podMonitor+: { additionalLabels: additionalLabels } } },
      // Additional labels that can be used so PodMonitor resource(s) can be discovered by Prometheus
      //
      // **Note:** This function merges passed data with existing values
      withAdditionalLabelsMixin(additionalLabels): { metrics+: { podMonitor+: { additionalLabels+: additionalLabels } } },
      // Create PodMonitor resource(s) for scraping metrics using PrometheusOperator
      //
      // Default: `false`
      withEnabled(enabled): { metrics+: { podMonitor+: { enabled: enabled } } },
      // Specify honorLabels parameter to add the scrape endpoint
      //
      // Default: `false`
      withHonorLabels(honorLabels): { metrics+: { podMonitor+: { honorLabels: honorLabels } } },
      // The interval at which metrics should be scraped
      //
      // Default: `"30s"`
      withInterval(interval): { metrics+: { podMonitor+: { interval: interval } } },
      // Metrics RelabelConfigs to apply to samples before ingestion.
      withMetricRelabelings(metricRelabelings): { metrics+: { podMonitor+: { metricRelabelings: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } } },
      // Metrics RelabelConfigs to apply to samples before ingestion.
      //
      // **Note:** This function appends passed data to existing values
      withMetricRelabelingsMixin(metricRelabelings): { metrics+: { podMonitor+: { metricRelabelings+: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } } },
      // The namespace in which the PodMonitor will be created
      //
      // Default: `""`
      withNamespace(namespace): { metrics+: { podMonitor+: { namespace: namespace } } },
      // Labels from the Kubernetes pod to be transferred to the created metrics
      withPodTargetLabels(podTargetLabels): { metrics+: { podMonitor+: { podTargetLabels: if std.isArray(v=podTargetLabels) then podTargetLabels else [podTargetLabels] } } },
      // Labels from the Kubernetes pod to be transferred to the created metrics
      //
      // **Note:** This function appends passed data to existing values
      withPodTargetLabelsMixin(podTargetLabels): { metrics+: { podMonitor+: { podTargetLabels+: if std.isArray(v=podTargetLabels) then podTargetLabels else [podTargetLabels] } } },
      // the pod port to scrape metrics from
      //
      // Default: `"metrics"`
      withPort(port): { metrics+: { podMonitor+: { port: port } } },
      // Metrics RelabelConfigs to apply to samples before scraping.
      withRelabelings(relabelings): { metrics+: { podMonitor+: { relabelings: if std.isArray(v=relabelings) then relabelings else [relabelings] } } },
      // Metrics RelabelConfigs to apply to samples before scraping.
      //
      // **Note:** This function appends passed data to existing values
      withRelabelingsMixin(relabelings): { metrics+: { podMonitor+: { relabelings+: if std.isArray(v=relabelings) then relabelings else [relabelings] } } },
      withRelabellings(relabellings): { metrics+: { podMonitor+: { relabellings: if std.isArray(v=relabellings) then relabellings else [relabellings] } } },
      // **Note:** This function appends passed data to existing values
      withRelabellingsMixin(relabellings): { metrics+: { podMonitor+: { relabellings+: if std.isArray(v=relabellings) then relabellings else [relabellings] } } },
      // Limit of how many samples should be scraped from every Pod
      //
      // Default: `false`
      withSampleLimit(sampleLimit): { metrics+: { podMonitor+: { sampleLimit: sampleLimit } } },
      // The timeout after which the scrape is ended
      //
      // Default: `""`
      withScrapeTimeout(scrapeTimeout): { metrics+: { podMonitor+: { scrapeTimeout: scrapeTimeout } } },
      // Limit of how many targets should be scraped
      //
      // Default: `false`
      withTargetLimit(targetLimit): { metrics+: { podMonitor+: { targetLimit: targetLimit } } },
      // [object] TLS configuration used for scrape endpoints used by Prometheus
      withTlsConfig(tlsConfig): { metrics+: { podMonitor+: { tlsConfig: tlsConfig } } },
      // [object] TLS configuration used for scrape endpoints used by Prometheus
      //
      // **Note:** This function merges passed data with existing values
      withTlsConfigMixin(tlsConfig): { metrics+: { podMonitor+: { tlsConfig+: tlsConfig } } },
    },
    prometheusRule: {
      // Transforms each element using the function f.
      mapRules(f): { metrics+: { prometheusRule+: { rules: std.map(f, super.rules) } } },
      // Additional labels for the prometheusRule
      withAdditionalLabels(additionalLabels): { metrics+: { prometheusRule+: { additionalLabels: additionalLabels } } },
      // Additional labels for the prometheusRule
      //
      // **Note:** This function merges passed data with existing values
      withAdditionalLabelsMixin(additionalLabels): { metrics+: { prometheusRule+: { additionalLabels+: additionalLabels } } },
      // Create a custom prometheusRule Resource for scraping metrics using PrometheusOperator
      //
      // Default: `false`
      withEnabled(enabled): { metrics+: { prometheusRule+: { enabled: enabled } } },
      // The namespace in which the prometheusRule will be created
      //
      // Default: `""`
      withNamespace(namespace): { metrics+: { prometheusRule+: { namespace: namespace } } },
      // Custom Prometheus rules
      withRules(rules): { metrics+: { prometheusRule+: { rules: if std.isArray(v=rules) then rules else [rules] } } },
      // Custom Prometheus rules
      //
      // **Note:** This function appends passed data to existing values
      withRulesMixin(rules): { metrics+: { prometheusRule+: { rules+: if std.isArray(v=rules) then rules else [rules] } } },
    },
    readinessProbe: {
      // Enable readinessProbe on Redis(R) replicas nodes
      //
      // Default: `true`
      withEnabled(enabled): { metrics+: { readinessProbe+: { enabled: enabled } } },
      // Failure threshold for readinessProbe
      //
      // Default: `3`
      withFailureThreshold(failureThreshold): { metrics+: { readinessProbe+: { failureThreshold: failureThreshold } } },
      // Initial delay seconds for readinessProbe
      //
      // Default: `5`
      withInitialDelaySeconds(initialDelaySeconds): { metrics+: { readinessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // Period seconds for readinessProbe
      //
      // Default: `10`
      withPeriodSeconds(periodSeconds): { metrics+: { readinessProbe+: { periodSeconds: periodSeconds } } },
      // Success threshold for readinessProbe
      //
      // Default: `1`
      withSuccessThreshold(successThreshold): { metrics+: { readinessProbe+: { successThreshold: successThreshold } } },
      // Timeout seconds for readinessProbe
      //
      // Default: `1`
      withTimeoutSeconds(timeoutSeconds): { metrics+: { readinessProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    service: {
      // Transforms each element using the function f.
      mapExtraPorts(f): { metrics+: { service+: { extraPorts: std.map(f, super.extraPorts) } } },
      // Transforms each element using the function f.
      mapLoadBalancerSourceRanges(f): { metrics+: { service+: { loadBalancerSourceRanges: std.map(f, super.loadBalancerSourceRanges) } } },
      ports: {
        // Redis(R) exporter service port
        //
        // Default: `9121`
        withHttp(http): { metrics+: { service+: { ports+: { http: http } } } },
      },
      // Additional custom annotations for Redis(R) exporter service
      withAnnotations(annotations): { metrics+: { service+: { annotations: annotations } } },
      // Additional custom annotations for Redis(R) exporter service
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { metrics+: { service+: { annotations+: annotations } } },
      // Redis(R) exporter service Cluster IP
      //
      // Default: `""`
      withClusterIP(clusterIP): { metrics+: { service+: { clusterIP: clusterIP } } },
      // Create Service resource(s) for scraping metrics using PrometheusOperator ServiceMonitor, can be disabled when using a PodMonitor
      //
      // Default: `true`
      withEnabled(enabled): { metrics+: { service+: { enabled: enabled } } },
      // Redis(R) exporter service external traffic policy
      //
      // Default: `"Cluster"`
      withExternalTrafficPolicy(externalTrafficPolicy): { metrics+: { service+: { externalTrafficPolicy: externalTrafficPolicy } } },
      // Extra ports to expose (normally used with the `sidecar` value)
      withExtraPorts(extraPorts): { metrics+: { service+: { extraPorts: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] } } },
      // Extra ports to expose (normally used with the `sidecar` value)
      //
      // **Note:** This function appends passed data to existing values
      withExtraPortsMixin(extraPorts): { metrics+: { service+: { extraPorts+: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] } } },
      // exporter service Load Balancer class if service type is `LoadBalancer` (optional, cloud specific)
      //
      // Default: `""`
      withLoadBalancerClass(loadBalancerClass): { metrics+: { service+: { loadBalancerClass: loadBalancerClass } } },
      // Redis(R) exporter service Load Balancer IP
      //
      // Default: `""`
      withLoadBalancerIP(loadBalancerIP): { metrics+: { service+: { loadBalancerIP: loadBalancerIP } } },
      // Redis(R) exporter service Load Balancer sources
      withLoadBalancerSourceRanges(loadBalancerSourceRanges): { metrics+: { service+: { loadBalancerSourceRanges: if std.isArray(v=loadBalancerSourceRanges) then loadBalancerSourceRanges else [loadBalancerSourceRanges] } } },
      // Redis(R) exporter service Load Balancer sources
      //
      // **Note:** This function appends passed data to existing values
      withLoadBalancerSourceRangesMixin(loadBalancerSourceRanges): { metrics+: { service+: { loadBalancerSourceRanges+: if std.isArray(v=loadBalancerSourceRanges) then loadBalancerSourceRanges else [loadBalancerSourceRanges] } } },
      withPorts(ports): { metrics+: { service+: { ports: ports } } },
      // **Note:** This function merges passed data with existing values
      withPortsMixin(ports): { metrics+: { service+: { ports+: ports } } },
      // Redis(R) exporter service type
      //
      // Default: `"ClusterIP"`
      withType(type): { metrics+: { service+: { type: type } } },
    },
    serviceMonitor: {
      // Transforms each element using the function f.
      mapAdditionalEndpoints(f): { metrics+: { serviceMonitor+: { additionalEndpoints: std.map(f, super.additionalEndpoints) } } },
      // Transforms each element using the function f.
      mapMetricRelabelings(f): { metrics+: { serviceMonitor+: { metricRelabelings: std.map(f, super.metricRelabelings) } } },
      // Transforms each element using the function f.
      mapPodTargetLabels(f): { metrics+: { serviceMonitor+: { podTargetLabels: std.map(f, super.podTargetLabels) } } },
      // Transforms each element using the function f.
      mapRelabelings(f): { metrics+: { serviceMonitor+: { relabelings: std.map(f, super.relabelings) } } },
      // Transforms each element using the function f.
      mapRelabellings(f): { metrics+: { serviceMonitor+: { relabellings: std.map(f, super.relabellings) } } },
      // Additional endpoints to scrape (e.g sentinel)
      withAdditionalEndpoints(additionalEndpoints): { metrics+: { serviceMonitor+: { additionalEndpoints: if std.isArray(v=additionalEndpoints) then additionalEndpoints else [additionalEndpoints] } } },
      // Additional endpoints to scrape (e.g sentinel)
      //
      // **Note:** This function appends passed data to existing values
      withAdditionalEndpointsMixin(additionalEndpoints): { metrics+: { serviceMonitor+: { additionalEndpoints+: if std.isArray(v=additionalEndpoints) then additionalEndpoints else [additionalEndpoints] } } },
      // Additional labels that can be used so ServiceMonitor resource(s) can be discovered by Prometheus
      withAdditionalLabels(additionalLabels): { metrics+: { serviceMonitor+: { additionalLabels: additionalLabels } } },
      // Additional labels that can be used so ServiceMonitor resource(s) can be discovered by Prometheus
      //
      // **Note:** This function merges passed data with existing values
      withAdditionalLabelsMixin(additionalLabels): { metrics+: { serviceMonitor+: { additionalLabels+: additionalLabels } } },
      // Create ServiceMonitor resource(s) for scraping metrics using PrometheusOperator
      //
      // Default: `false`
      withEnabled(enabled): { metrics+: { serviceMonitor+: { enabled: enabled } } },
      // Specify honorLabels parameter to add the scrape endpoint
      //
      // Default: `false`
      withHonorLabels(honorLabels): { metrics+: { serviceMonitor+: { honorLabels: honorLabels } } },
      // The interval at which metrics should be scraped
      //
      // Default: `"30s"`
      withInterval(interval): { metrics+: { serviceMonitor+: { interval: interval } } },
      // Metrics RelabelConfigs to apply to samples before ingestion.
      withMetricRelabelings(metricRelabelings): { metrics+: { serviceMonitor+: { metricRelabelings: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } } },
      // Metrics RelabelConfigs to apply to samples before ingestion.
      //
      // **Note:** This function appends passed data to existing values
      withMetricRelabelingsMixin(metricRelabelings): { metrics+: { serviceMonitor+: { metricRelabelings+: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } } },
      // The namespace in which the ServiceMonitor will be created
      //
      // Default: `""`
      withNamespace(namespace): { metrics+: { serviceMonitor+: { namespace: namespace } } },
      // Labels from the Kubernetes pod to be transferred to the created metrics
      withPodTargetLabels(podTargetLabels): { metrics+: { serviceMonitor+: { podTargetLabels: if std.isArray(v=podTargetLabels) then podTargetLabels else [podTargetLabels] } } },
      // Labels from the Kubernetes pod to be transferred to the created metrics
      //
      // **Note:** This function appends passed data to existing values
      withPodTargetLabelsMixin(podTargetLabels): { metrics+: { serviceMonitor+: { podTargetLabels+: if std.isArray(v=podTargetLabels) then podTargetLabels else [podTargetLabels] } } },
      // the service port to scrape metrics from
      //
      // Default: `"http-metrics"`
      withPort(port): { metrics+: { serviceMonitor+: { port: port } } },
      // Metrics RelabelConfigs to apply to samples before scraping.
      withRelabelings(relabelings): { metrics+: { serviceMonitor+: { relabelings: if std.isArray(v=relabelings) then relabelings else [relabelings] } } },
      // Metrics RelabelConfigs to apply to samples before scraping.
      //
      // **Note:** This function appends passed data to existing values
      withRelabelingsMixin(relabelings): { metrics+: { serviceMonitor+: { relabelings+: if std.isArray(v=relabelings) then relabelings else [relabelings] } } },
      withRelabellings(relabellings): { metrics+: { serviceMonitor+: { relabellings: if std.isArray(v=relabellings) then relabellings else [relabellings] } } },
      // **Note:** This function appends passed data to existing values
      withRelabellingsMixin(relabellings): { metrics+: { serviceMonitor+: { relabellings+: if std.isArray(v=relabellings) then relabellings else [relabellings] } } },
      // Limit of how many samples should be scraped from every Pod
      //
      // Default: `false`
      withSampleLimit(sampleLimit): { metrics+: { serviceMonitor+: { sampleLimit: sampleLimit } } },
      // The timeout after which the scrape is ended
      //
      // Default: `""`
      withScrapeTimeout(scrapeTimeout): { metrics+: { serviceMonitor+: { scrapeTimeout: scrapeTimeout } } },
      // Limit of how many targets should be scraped
      //
      // Default: `false`
      withTargetLimit(targetLimit): { metrics+: { serviceMonitor+: { targetLimit: targetLimit } } },
      // [object] TLS configuration used for scrape endpoints used by Prometheus
      withTlsConfig(tlsConfig): { metrics+: { serviceMonitor+: { tlsConfig: tlsConfig } } },
      // [object] TLS configuration used for scrape endpoints used by Prometheus
      //
      // **Note:** This function merges passed data with existing values
      withTlsConfigMixin(tlsConfig): { metrics+: { serviceMonitor+: { tlsConfig+: tlsConfig } } },
    },
    startupProbe: {
      // Enable startupProbe on Redis(R) replicas nodes
      //
      // Default: `false`
      withEnabled(enabled): { metrics+: { startupProbe+: { enabled: enabled } } },
      // Failure threshold for startupProbe
      //
      // Default: `5`
      withFailureThreshold(failureThreshold): { metrics+: { startupProbe+: { failureThreshold: failureThreshold } } },
      // Initial delay seconds for startupProbe
      //
      // Default: `10`
      withInitialDelaySeconds(initialDelaySeconds): { metrics+: { startupProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // Period seconds for startupProbe
      //
      // Default: `10`
      withPeriodSeconds(periodSeconds): { metrics+: { startupProbe+: { periodSeconds: periodSeconds } } },
      // Success threshold for startupProbe
      //
      // Default: `1`
      withSuccessThreshold(successThreshold): { metrics+: { startupProbe+: { successThreshold: successThreshold } } },
      // Timeout seconds for startupProbe
      //
      // Default: `5`
      withTimeoutSeconds(timeoutSeconds): { metrics+: { startupProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    // Override default metrics container init command (useful when using custom images)
    withCommand(command): { metrics+: { command: if std.isArray(v=command) then command else [command] } },
    // Override default metrics container init command (useful when using custom images)
    //
    // **Note:** This function appends passed data to existing values
    withCommandMixin(command): { metrics+: { command+: if std.isArray(v=command) then command else [command] } },
    withContainerPorts(containerPorts): { metrics+: { containerPorts: containerPorts } },
    // **Note:** This function merges passed data with existing values
    withContainerPortsMixin(containerPorts): { metrics+: { containerPorts+: containerPorts } },
    withContainerSecurityContext(containerSecurityContext): { metrics+: { containerSecurityContext: containerSecurityContext } },
    // **Note:** This function merges passed data with existing values
    withContainerSecurityContextMixin(containerSecurityContext): { metrics+: { containerSecurityContext+: containerSecurityContext } },
    // Custom livenessProbe that overrides the default one
    withCustomLivenessProbe(customLivenessProbe): { metrics+: { customLivenessProbe: customLivenessProbe } },
    // Custom livenessProbe that overrides the default one
    //
    // **Note:** This function merges passed data with existing values
    withCustomLivenessProbeMixin(customLivenessProbe): { metrics+: { customLivenessProbe+: customLivenessProbe } },
    // Custom readinessProbe that overrides the default one
    withCustomReadinessProbe(customReadinessProbe): { metrics+: { customReadinessProbe: customReadinessProbe } },
    // Custom readinessProbe that overrides the default one
    //
    // **Note:** This function merges passed data with existing values
    withCustomReadinessProbeMixin(customReadinessProbe): { metrics+: { customReadinessProbe+: customReadinessProbe } },
    // Custom startupProbe that overrides the default one
    withCustomStartupProbe(customStartupProbe): { metrics+: { customStartupProbe: customStartupProbe } },
    // Custom startupProbe that overrides the default one
    //
    // **Note:** This function merges passed data with existing values
    withCustomStartupProbeMixin(customStartupProbe): { metrics+: { customStartupProbe+: customStartupProbe } },
    // Start a sidecar prometheus exporter to expose Redis(R) metrics
    //
    // Default: `false`
    withEnabled(enabled): { metrics+: { enabled: enabled } },
    // Extra arguments for Redis(R) exporter, for example:
    withExtraArgs(extraArgs): { metrics+: { extraArgs: extraArgs } },
    // Extra arguments for Redis(R) exporter, for example:
    //
    // **Note:** This function merges passed data with existing values
    withExtraArgsMixin(extraArgs): { metrics+: { extraArgs+: extraArgs } },
    // Array with extra environment variables to add to Redis(R) exporter
    withExtraEnvVars(extraEnvVars): { metrics+: { extraEnvVars: if std.isArray(v=extraEnvVars) then extraEnvVars else [extraEnvVars] } },
    // Array with extra environment variables to add to Redis(R) exporter
    //
    // **Note:** This function appends passed data to existing values
    withExtraEnvVarsMixin(extraEnvVars): { metrics+: { extraEnvVars+: if std.isArray(v=extraEnvVars) then extraEnvVars else [extraEnvVars] } },
    // Optionally specify extra list of additional volumeMounts for the Redis(R) metrics sidecar
    withExtraVolumeMounts(extraVolumeMounts): { metrics+: { extraVolumeMounts: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // Optionally specify extra list of additional volumeMounts for the Redis(R) metrics sidecar
    //
    // **Note:** This function appends passed data to existing values
    withExtraVolumeMountsMixin(extraVolumeMounts): { metrics+: { extraVolumeMounts+: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // Optionally specify extra list of additional volumes for the Redis(R) metrics sidecar
    withExtraVolumes(extraVolumes): { metrics+: { extraVolumes: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // Optionally specify extra list of additional volumes for the Redis(R) metrics sidecar
    //
    // **Note:** This function appends passed data to existing values
    withExtraVolumesMixin(extraVolumes): { metrics+: { extraVolumes+: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    withFips(fips): { metrics+: { fips: fips } },
    // **Note:** This function merges passed data with existing values
    withFipsMixin(fips): { metrics+: { fips+: fips } },
    withImage(image): { metrics+: { image: image } },
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { metrics+: { image+: image } },
    withLivenessProbe(livenessProbe): { metrics+: { livenessProbe: livenessProbe } },
    // **Note:** This function merges passed data with existing values
    withLivenessProbeMixin(livenessProbe): { metrics+: { livenessProbe+: livenessProbe } },
    // [object] Annotations for Redis(R) exporter pods
    withPodAnnotations(podAnnotations): { metrics+: { podAnnotations: podAnnotations } },
    // [object] Annotations for Redis(R) exporter pods
    //
    // **Note:** This function merges passed data with existing values
    withPodAnnotationsMixin(podAnnotations): { metrics+: { podAnnotations+: podAnnotations } },
    // Extra labels for Redis(R) exporter pods
    withPodLabels(podLabels): { metrics+: { podLabels: podLabels } },
    // Extra labels for Redis(R) exporter pods
    //
    // **Note:** This function merges passed data with existing values
    withPodLabelsMixin(podLabels): { metrics+: { podLabels+: podLabels } },
    withPodMonitor(podMonitor): { metrics+: { podMonitor: podMonitor } },
    // **Note:** This function merges passed data with existing values
    withPodMonitorMixin(podMonitor): { metrics+: { podMonitor+: podMonitor } },
    withPrometheusRule(prometheusRule): { metrics+: { prometheusRule: prometheusRule } },
    // **Note:** This function merges passed data with existing values
    withPrometheusRuleMixin(prometheusRule): { metrics+: { prometheusRule+: prometheusRule } },
    withReadinessProbe(readinessProbe): { metrics+: { readinessProbe: readinessProbe } },
    // **Note:** This function merges passed data with existing values
    withReadinessProbeMixin(readinessProbe): { metrics+: { readinessProbe+: readinessProbe } },
    // A way to specify an alternative Redis(R) hostname
    //
    // Default: `"localhost"`
    withRedisTargetHost(redisTargetHost): { metrics+: { redisTargetHost: redisTargetHost } },
    // Set container requests and limits for different resources like CPU or memory (essential for production workloads)
    withResources(resources): { metrics+: { resources: resources } },
    // Set container requests and limits for different resources like CPU or memory (essential for production workloads)
    //
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { metrics+: { resources+: resources } },
    // Set container resources according to one common preset (allowed values: none, nano, micro, small, medium, large, xlarge, 2xlarge). This is ignored if metrics.resources is set (metrics.resources is recommended for production).
    //
    // Default: `"nano"`
    withResourcesPreset(resourcesPreset): { metrics+: { resourcesPreset: resourcesPreset } },
    withService(service): { metrics+: { service: service } },
    // **Note:** This function merges passed data with existing values
    withServiceMixin(service): { metrics+: { service+: service } },
    withServiceMonitor(serviceMonitor): { metrics+: { serviceMonitor: serviceMonitor } },
    // **Note:** This function merges passed data with existing values
    withServiceMonitorMixin(serviceMonitor): { metrics+: { serviceMonitor+: serviceMonitor } },
    withStartupProbe(startupProbe): { metrics+: { startupProbe: startupProbe } },
    // **Note:** This function merges passed data with existing values
    withStartupProbeMixin(startupProbe): { metrics+: { startupProbe+: startupProbe } },
  },
  networkPolicy: {
    // Transforms each element using the function f.
    mapExtraEgress(f): { networkPolicy+: { extraEgress: std.map(f, super.extraEgress) } },
    // Transforms each element using the function f.
    mapExtraIngress(f): { networkPolicy+: { extraIngress: std.map(f, super.extraIngress) } },
    metrics: {
      // Don't require client label for connections for metrics endpoint
      //
      // Default: `true`
      withAllowExternal(allowExternal): { networkPolicy+: { metrics+: { allowExternal: allowExternal } } },
      // Labels to match to allow traffic from other namespaces to metrics endpoint
      withIngressNSMatchLabels(ingressNSMatchLabels): { networkPolicy+: { metrics+: { ingressNSMatchLabels: ingressNSMatchLabels } } },
      // Labels to match to allow traffic from other namespaces to metrics endpoint
      //
      // **Note:** This function merges passed data with existing values
      withIngressNSMatchLabelsMixin(ingressNSMatchLabels): { networkPolicy+: { metrics+: { ingressNSMatchLabels+: ingressNSMatchLabels } } },
      // Pod labels to match to allow traffic from other namespaces to metrics endpoint
      withIngressNSPodMatchLabels(ingressNSPodMatchLabels): { networkPolicy+: { metrics+: { ingressNSPodMatchLabels: ingressNSPodMatchLabels } } },
      // Pod labels to match to allow traffic from other namespaces to metrics endpoint
      //
      // **Note:** This function merges passed data with existing values
      withIngressNSPodMatchLabelsMixin(ingressNSPodMatchLabels): { networkPolicy+: { metrics+: { ingressNSPodMatchLabels+: ingressNSPodMatchLabels } } },
    },
    // Allow access from pods with client label set to "true". Ignored if `networkPolicy.allowExternal` is true.
    //
    // Default: `true`
    withAddExternalClientAccess(addExternalClientAccess): { networkPolicy+: { addExternalClientAccess: addExternalClientAccess } },
    // Don't require client label for connections
    //
    // Default: `true`
    withAllowExternal(allowExternal): { networkPolicy+: { allowExternal: allowExternal } },
    // Allow the pod to access any range of port and all destinations.
    //
    // Default: `true`
    withAllowExternalEgress(allowExternalEgress): { networkPolicy+: { allowExternalEgress: allowExternalEgress } },
    // Enable creation of NetworkPolicy resources
    //
    // Default: `true`
    withEnabled(enabled): { networkPolicy+: { enabled: enabled } },
    // Add extra egress rules to the NetworkPolicy
    withExtraEgress(extraEgress): { networkPolicy+: { extraEgress: if std.isArray(v=extraEgress) then extraEgress else [extraEgress] } },
    // Add extra egress rules to the NetworkPolicy
    //
    // **Note:** This function appends passed data to existing values
    withExtraEgressMixin(extraEgress): { networkPolicy+: { extraEgress+: if std.isArray(v=extraEgress) then extraEgress else [extraEgress] } },
    // Add extra ingress rules to the NetworkPolicy
    withExtraIngress(extraIngress): { networkPolicy+: { extraIngress: if std.isArray(v=extraIngress) then extraIngress else [extraIngress] } },
    // Add extra ingress rules to the NetworkPolicy
    //
    // **Note:** This function appends passed data to existing values
    withExtraIngressMixin(extraIngress): { networkPolicy+: { extraIngress+: if std.isArray(v=extraIngress) then extraIngress else [extraIngress] } },
    // Labels to match to allow traffic from other namespaces
    withIngressNSMatchLabels(ingressNSMatchLabels): { networkPolicy+: { ingressNSMatchLabels: ingressNSMatchLabels } },
    // Labels to match to allow traffic from other namespaces
    //
    // **Note:** This function merges passed data with existing values
    withIngressNSMatchLabelsMixin(ingressNSMatchLabels): { networkPolicy+: { ingressNSMatchLabels+: ingressNSMatchLabels } },
    // Pod labels to match to allow traffic from other namespaces
    withIngressNSPodMatchLabels(ingressNSPodMatchLabels): { networkPolicy+: { ingressNSPodMatchLabels: ingressNSPodMatchLabels } },
    // Pod labels to match to allow traffic from other namespaces
    //
    // **Note:** This function merges passed data with existing values
    withIngressNSPodMatchLabelsMixin(ingressNSPodMatchLabels): { networkPolicy+: { ingressNSPodMatchLabels+: ingressNSPodMatchLabels } },
    // [object] Labels to match pods in the same release to allow traffic from. Ignored if `networkPolicy.allowExternal` is true.
    withIngressReleaseMatchLabels(ingressReleaseMatchLabels): { networkPolicy+: { ingressReleaseMatchLabels: ingressReleaseMatchLabels } },
    // [object] Labels to match pods in the same release to allow traffic from. Ignored if `networkPolicy.allowExternal` is true.
    //
    // **Note:** This function merges passed data with existing values
    withIngressReleaseMatchLabelsMixin(ingressReleaseMatchLabels): { networkPolicy+: { ingressReleaseMatchLabels+: ingressReleaseMatchLabels } },
    withMetrics(metrics): { networkPolicy+: { metrics: metrics } },
    // **Note:** This function merges passed data with existing values
    withMetricsMixin(metrics): { networkPolicy+: { metrics+: metrics } },
  },
  podSecurityPolicy: {
    // Whether to create a PodSecurityPolicy. WARNING: PodSecurityPolicy is deprecated in Kubernetes v1.21 or later, unavailable in v1.25 or later
    //
    // Default: `false`
    withCreate(create): { podSecurityPolicy+: { create: create } },
    // Enable PodSecurityPolicy's RBAC rules
    //
    // Default: `false`
    withEnabled(enabled): { podSecurityPolicy+: { enabled: enabled } },
  },
  rbac: {
    // Transforms each element using the function f.
    mapRules(f): { rbac+: { rules: std.map(f, super.rules) } },
    // Specifies whether RBAC resources should be created
    //
    // Default: `false`
    withCreate(create): { rbac+: { create: create } },
    // Custom RBAC rules to set
    withRules(rules): { rbac+: { rules: if std.isArray(v=rules) then rules else [rules] } },
    // Custom RBAC rules to set
    //
    // **Note:** This function appends passed data to existing values
    withRulesMixin(rules): { rbac+: { rules+: if std.isArray(v=rules) then rules else [rules] } },
  },
  replica: {
    autoscaling: {
      // Enable replica autoscaling settings
      //
      // Default: `false`
      withEnabled(enabled): { replica+: { autoscaling+: { enabled: enabled } } },
      // Maximum replicas for the pod autoscaling
      //
      // Default: `11`
      withMaxReplicas(maxReplicas): { replica+: { autoscaling+: { maxReplicas: maxReplicas } } },
      // Minimum replicas for the pod autoscaling
      //
      // Default: `1`
      withMinReplicas(minReplicas): { replica+: { autoscaling+: { minReplicas: minReplicas } } },
      // Percentage of CPU to consider when autoscaling
      //
      // Default: `""`
      withTargetCPU(targetCPU): { replica+: { autoscaling+: { targetCPU: targetCPU } } },
      // Percentage of Memory to consider when autoscaling
      //
      // Default: `""`
      withTargetMemory(targetMemory): { replica+: { autoscaling+: { targetMemory: targetMemory } } },
    },
    containerPorts: {
      // Container port to open on Redis(R) replicas nodes
      //
      // Default: `6379`
      withRedis(redis): { replica+: { containerPorts+: { redis: redis } } },
    },
    containerSecurityContext: {
      capabilities: {
        // Transforms each element using the function f.
        mapDrop(f): { replica+: { containerSecurityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } },
        // Set Redis(R) replicas containers' Security Context capabilities to drop
        withDrop(drop): { replica+: { containerSecurityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } },
        // Set Redis(R) replicas containers' Security Context capabilities to drop
        //
        // **Note:** This function appends passed data to existing values
        withDropMixin(drop): { replica+: { containerSecurityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } },
      },
      seccompProfile: {
        // Set Redis(R) replicas containers' Security Context seccompProfile
        //
        // Default: `"RuntimeDefault"`
        withType(type): { replica+: { containerSecurityContext+: { seccompProfile+: { type: type } } } },
      },
      // Set Redis(R) replicas pod's Security Context allowPrivilegeEscalation
      //
      // Default: `false`
      withAllowPrivilegeEscalation(allowPrivilegeEscalation): { replica+: { containerSecurityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } },
      withCapabilities(capabilities): { replica+: { containerSecurityContext+: { capabilities: capabilities } } },
      // **Note:** This function merges passed data with existing values
      withCapabilitiesMixin(capabilities): { replica+: { containerSecurityContext+: { capabilities+: capabilities } } },
      // Enabled Redis(R) replicas containers' Security Context
      //
      // Default: `true`
      withEnabled(enabled): { replica+: { containerSecurityContext+: { enabled: enabled } } },
      // Set container's Security Context read-only root filesystem
      //
      // Default: `true`
      withReadOnlyRootFilesystem(readOnlyRootFilesystem): { replica+: { containerSecurityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } } },
      // Set Redis(R) replicas containers' Security Context runAsGroup
      //
      // Default: `1001`
      withRunAsGroup(runAsGroup): { replica+: { containerSecurityContext+: { runAsGroup: runAsGroup } } },
      // Set Redis(R) replicas containers' Security Context runAsNonRoot
      //
      // Default: `true`
      withRunAsNonRoot(runAsNonRoot): { replica+: { containerSecurityContext+: { runAsNonRoot: runAsNonRoot } } },
      // Set Redis(R) replicas containers' Security Context runAsUser
      //
      // Default: `1001`
      withRunAsUser(runAsUser): { replica+: { containerSecurityContext+: { runAsUser: runAsUser } } },
      // [object,nullable] Set SELinux options in container
      withSeLinuxOptions(seLinuxOptions): { replica+: { containerSecurityContext+: { seLinuxOptions: seLinuxOptions } } },
      // [object,nullable] Set SELinux options in container
      //
      // **Note:** This function merges passed data with existing values
      withSeLinuxOptionsMixin(seLinuxOptions): { replica+: { containerSecurityContext+: { seLinuxOptions+: seLinuxOptions } } },
      withSeccompProfile(seccompProfile): { replica+: { containerSecurityContext+: { seccompProfile: seccompProfile } } },
      // **Note:** This function merges passed data with existing values
      withSeccompProfileMixin(seccompProfile): { replica+: { containerSecurityContext+: { seccompProfile+: seccompProfile } } },
    },
    externalMaster: {
      // Use external master for bootstrapping
      //
      // Default: `false`
      withEnabled(enabled): { replica+: { externalMaster+: { enabled: enabled } } },
      // External master host to bootstrap from
      //
      // Default: `""`
      withHost(host): { replica+: { externalMaster+: { host: host } } },
      // Port for Redis service external master host
      //
      // Default: `6379`
      withPort(port): { replica+: { externalMaster+: { port: port } } },
    },
    fips: {
      // Configure OpenSSL FIPS mode: '', 'restricted', 'relaxed', 'off'. If empty (""), 'global.defaultFips' would be used
      //
      // Default: `""`
      withOpenssl(openssl): { replica+: { fips+: { openssl: openssl } } },
    },
    livenessProbe: {
      // Enable livenessProbe on Redis(R) replicas nodes
      //
      // Default: `true`
      withEnabled(enabled): { replica+: { livenessProbe+: { enabled: enabled } } },
      // Failure threshold for livenessProbe
      //
      // Default: `5`
      withFailureThreshold(failureThreshold): { replica+: { livenessProbe+: { failureThreshold: failureThreshold } } },
      // Initial delay seconds for livenessProbe
      //
      // Default: `20`
      withInitialDelaySeconds(initialDelaySeconds): { replica+: { livenessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // Period seconds for livenessProbe
      //
      // Default: `5`
      withPeriodSeconds(periodSeconds): { replica+: { livenessProbe+: { periodSeconds: periodSeconds } } },
      // Success threshold for livenessProbe
      //
      // Default: `1`
      withSuccessThreshold(successThreshold): { replica+: { livenessProbe+: { successThreshold: successThreshold } } },
      // Timeout seconds for livenessProbe
      //
      // Default: `5`
      withTimeoutSeconds(timeoutSeconds): { replica+: { livenessProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    // Transforms each element using the function f.
    mapArgs(f): { replica+: { args: std.map(f, super.args) } },
    // Transforms each element using the function f.
    mapCommand(f): { replica+: { command: std.map(f, super.command) } },
    // Transforms each element using the function f.
    mapDisableCommands(f): { replica+: { disableCommands: std.map(f, super.disableCommands) } },
    // Transforms each element using the function f.
    mapExtraEnvVars(f): { replica+: { extraEnvVars: std.map(f, super.extraEnvVars) } },
    // Transforms each element using the function f.
    mapExtraFlags(f): { replica+: { extraFlags: std.map(f, super.extraFlags) } },
    // Transforms each element using the function f.
    mapExtraVolumeMounts(f): { replica+: { extraVolumeMounts: std.map(f, super.extraVolumeMounts) } },
    // Transforms each element using the function f.
    mapExtraVolumes(f): { replica+: { extraVolumes: std.map(f, super.extraVolumes) } },
    // Transforms each element using the function f.
    mapHostAliases(f): { replica+: { hostAliases: std.map(f, super.hostAliases) } },
    // Transforms each element using the function f.
    mapInitContainers(f): { replica+: { initContainers: std.map(f, super.initContainers) } },
    // Transforms each element using the function f.
    mapPreExecCmds(f): { replica+: { preExecCmds: std.map(f, super.preExecCmds) } },
    // Transforms each element using the function f.
    mapSidecars(f): { replica+: { sidecars: std.map(f, super.sidecars) } },
    // Transforms each element using the function f.
    mapTolerations(f): { replica+: { tolerations: std.map(f, super.tolerations) } },
    // Transforms each element using the function f.
    mapTopologySpreadConstraints(f): { replica+: { topologySpreadConstraints: std.map(f, super.topologySpreadConstraints) } },
    nodeAffinityPreset: {
      // Transforms each element using the function f.
      mapValues(f): { replica+: { nodeAffinityPreset+: { values: std.map(f, super.values) } } },
      // Node label key to match. Ignored if `replica.affinity` is set
      //
      // Default: `""`
      withKey(key): { replica+: { nodeAffinityPreset+: { key: key } } },
      // Node affinity preset type. Ignored if `replica.affinity` is set. Allowed values: `soft` or `hard`
      //
      // Default: `""`
      withType(type): { replica+: { nodeAffinityPreset+: { type: type } } },
      // Node label values to match. Ignored if `replica.affinity` is set
      withValues(values): { replica+: { nodeAffinityPreset+: { values: if std.isArray(v=values) then values else [values] } } },
      // Node label values to match. Ignored if `replica.affinity` is set
      //
      // **Note:** This function appends passed data to existing values
      withValuesMixin(values): { replica+: { nodeAffinityPreset+: { values+: if std.isArray(v=values) then values else [values] } } },
    },
    pdb: {
      // Enable/disable a Pod Disruption Budget creation
      //
      // Default: `true`
      withCreate(create): { replica+: { pdb+: { create: create } } },
      // [object] Maximum number/percentage of pods that may be made unavailable. Defaults to `1` if both `replica.pdb.minAvailable` and `replica.pdb.maxUnavailable` are empty.
      //
      // Default: `""`
      withMaxUnavailable(maxUnavailable): { replica+: { pdb+: { maxUnavailable: maxUnavailable } } },
      // [object] Minimum number/percentage of pods that should remain scheduled
      //
      // Default: `""`
      withMinAvailable(minAvailable): { replica+: { pdb+: { minAvailable: minAvailable } } },
    },
    persistence: {
      // Transforms each element using the function f.
      mapAccessModes(f): { replica+: { persistence+: { accessModes: std.map(f, super.accessModes) } } },
      // Persistent Volume access modes
      withAccessModes(accessModes): { replica+: { persistence+: { accessModes: if std.isArray(v=accessModes) then accessModes else [accessModes] } } },
      // Persistent Volume access modes
      //
      // **Note:** This function appends passed data to existing values
      withAccessModesMixin(accessModes): { replica+: { persistence+: { accessModes+: if std.isArray(v=accessModes) then accessModes else [accessModes] } } },
      // Additional custom annotations for the PVC
      withAnnotations(annotations): { replica+: { persistence+: { annotations: annotations } } },
      // Additional custom annotations for the PVC
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { replica+: { persistence+: { annotations+: annotations } } },
      // Custom PVC data source
      withDataSource(dataSource): { replica+: { persistence+: { dataSource: dataSource } } },
      // Custom PVC data source
      //
      // **Note:** This function merges passed data with existing values
      withDataSourceMixin(dataSource): { replica+: { persistence+: { dataSource+: dataSource } } },
      // Enable persistence on Redis(R) replicas nodes using Persistent Volume Claims
      //
      // Default: `true`
      withEnabled(enabled): { replica+: { persistence+: { enabled: enabled } } },
      // Use a existing PVC which must be created manually before bound
      //
      // Default: `""`
      withExistingClaim(existingClaim): { replica+: { persistence+: { existingClaim: existingClaim } } },
      // Additional custom labels for the PVC
      withLabels(labels): { replica+: { persistence+: { labels: labels } } },
      // Additional custom labels for the PVC
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { replica+: { persistence+: { labels+: labels } } },
      // Provide a medium for `emptyDir` volumes.
      //
      // Default: `""`
      withMedium(medium): { replica+: { persistence+: { medium: medium } } },
      // The path the volume will be mounted at on Redis(R) replicas containers
      //
      // Default: `"/data"`
      withPath(path): { replica+: { persistence+: { path: path } } },
      // Additional labels to match for the PVC
      withSelector(selector): { replica+: { persistence+: { selector: selector } } },
      // Additional labels to match for the PVC
      //
      // **Note:** This function merges passed data with existing values
      withSelectorMixin(selector): { replica+: { persistence+: { selector+: selector } } },
      // Persistent Volume size
      //
      // Default: `"8Gi"`
      withSize(size): { replica+: { persistence+: { size: size } } },
      // Set this to enable a size limit for `emptyDir` volumes.
      //
      // Default: `""`
      withSizeLimit(sizeLimit): { replica+: { persistence+: { sizeLimit: sizeLimit } } },
      // Persistent Volume storage class
      //
      // Default: `""`
      withStorageClass(storageClass): { replica+: { persistence+: { storageClass: storageClass } } },
      // The subdirectory of the volume to mount on Redis(R) replicas containers
      //
      // Default: `""`
      withSubPath(subPath): { replica+: { persistence+: { subPath: subPath } } },
      // Used to construct the subPath subdirectory of the volume to mount on Redis(R) replicas containers
      //
      // Default: `""`
      withSubPathExpr(subPathExpr): { replica+: { persistence+: { subPathExpr: subPathExpr } } },
    },
    persistentVolumeClaimRetentionPolicy: {
      // Controls if and how PVCs are deleted during the lifecycle of a StatefulSet
      //
      // Default: `false`
      withEnabled(enabled): { replica+: { persistentVolumeClaimRetentionPolicy+: { enabled: enabled } } },
      // Volume retention behavior that applies when the StatefulSet is deleted
      //
      // Default: `"Retain"`
      withWhenDeleted(whenDeleted): { replica+: { persistentVolumeClaimRetentionPolicy+: { whenDeleted: whenDeleted } } },
      // Volume retention behavior when the replica count of the StatefulSet is reduced
      //
      // Default: `"Retain"`
      withWhenScaled(whenScaled): { replica+: { persistentVolumeClaimRetentionPolicy+: { whenScaled: whenScaled } } },
    },
    podSecurityContext: {
      // Transforms each element using the function f.
      mapSupplementalGroups(f): { replica+: { podSecurityContext+: { supplementalGroups: std.map(f, super.supplementalGroups) } } },
      // Transforms each element using the function f.
      mapSysctls(f): { replica+: { podSecurityContext+: { sysctls: std.map(f, super.sysctls) } } },
      // Enabled Redis(R) replicas pods' Security Context
      //
      // Default: `true`
      withEnabled(enabled): { replica+: { podSecurityContext+: { enabled: enabled } } },
      // Set Redis(R) replicas pod's Security Context fsGroup
      //
      // Default: `1001`
      withFsGroup(fsGroup): { replica+: { podSecurityContext+: { fsGroup: fsGroup } } },
      // Set filesystem group change policy
      //
      // Default: `"Always"`
      withFsGroupChangePolicy(fsGroupChangePolicy): { replica+: { podSecurityContext+: { fsGroupChangePolicy: fsGroupChangePolicy } } },
      // Set filesystem extra groups
      withSupplementalGroups(supplementalGroups): { replica+: { podSecurityContext+: { supplementalGroups: if std.isArray(v=supplementalGroups) then supplementalGroups else [supplementalGroups] } } },
      // Set filesystem extra groups
      //
      // **Note:** This function appends passed data to existing values
      withSupplementalGroupsMixin(supplementalGroups): { replica+: { podSecurityContext+: { supplementalGroups+: if std.isArray(v=supplementalGroups) then supplementalGroups else [supplementalGroups] } } },
      // Set kernel settings using the sysctl interface
      withSysctls(sysctls): { replica+: { podSecurityContext+: { sysctls: if std.isArray(v=sysctls) then sysctls else [sysctls] } } },
      // Set kernel settings using the sysctl interface
      //
      // **Note:** This function appends passed data to existing values
      withSysctlsMixin(sysctls): { replica+: { podSecurityContext+: { sysctls+: if std.isArray(v=sysctls) then sysctls else [sysctls] } } },
    },
    readinessProbe: {
      // Enable readinessProbe on Redis(R) replicas nodes
      //
      // Default: `true`
      withEnabled(enabled): { replica+: { readinessProbe+: { enabled: enabled } } },
      // Failure threshold for readinessProbe
      //
      // Default: `5`
      withFailureThreshold(failureThreshold): { replica+: { readinessProbe+: { failureThreshold: failureThreshold } } },
      // Initial delay seconds for readinessProbe
      //
      // Default: `20`
      withInitialDelaySeconds(initialDelaySeconds): { replica+: { readinessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // Period seconds for readinessProbe
      //
      // Default: `5`
      withPeriodSeconds(periodSeconds): { replica+: { readinessProbe+: { periodSeconds: periodSeconds } } },
      // Success threshold for readinessProbe
      //
      // Default: `1`
      withSuccessThreshold(successThreshold): { replica+: { readinessProbe+: { successThreshold: successThreshold } } },
      // Timeout seconds for readinessProbe
      //
      // Default: `1`
      withTimeoutSeconds(timeoutSeconds): { replica+: { readinessProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    service: {
      // Transforms each element using the function f.
      mapExtraPorts(f): { replica+: { service+: { extraPorts: std.map(f, super.extraPorts) } } },
      // Transforms each element using the function f.
      mapLoadBalancerSourceRanges(f): { replica+: { service+: { loadBalancerSourceRanges: std.map(f, super.loadBalancerSourceRanges) } } },
      nodePorts: {
        // Node port for Redis(R) replicas
        //
        // Default: `""`
        withRedis(redis): { replica+: { service+: { nodePorts+: { redis: redis } } } },
      },
      ports: {
        // Redis(R) replicas service port
        //
        // Default: `6379`
        withRedis(redis): { replica+: { service+: { ports+: { redis: redis } } } },
      },
      // Additional custom annotations for Redis(R) replicas service
      withAnnotations(annotations): { replica+: { service+: { annotations: annotations } } },
      // Additional custom annotations for Redis(R) replicas service
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { replica+: { service+: { annotations+: annotations } } },
      // Redis(R) replicas service Cluster IP
      //
      // Default: `""`
      withClusterIP(clusterIP): { replica+: { service+: { clusterIP: clusterIP } } },
      // Redis(R) replicas service external traffic policy
      //
      // Default: `"Cluster"`
      withExternalTrafficPolicy(externalTrafficPolicy): { replica+: { service+: { externalTrafficPolicy: externalTrafficPolicy } } },
      // Extra ports to expose (normally used with the `sidecar` value)
      withExtraPorts(extraPorts): { replica+: { service+: { extraPorts: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] } } },
      // Extra ports to expose (normally used with the `sidecar` value)
      //
      // **Note:** This function appends passed data to existing values
      withExtraPortsMixin(extraPorts): { replica+: { service+: { extraPorts+: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] } } },
      // Redis(R) replicas service internal traffic policy (requires Kubernetes v1.22 or greater to be usable)
      //
      // Default: `"Cluster"`
      withInternalTrafficPolicy(internalTrafficPolicy): { replica+: { service+: { internalTrafficPolicy: internalTrafficPolicy } } },
      // replicas service Load Balancer class if service type is `LoadBalancer` (optional, cloud specific)
      //
      // Default: `""`
      withLoadBalancerClass(loadBalancerClass): { replica+: { service+: { loadBalancerClass: loadBalancerClass } } },
      // Redis(R) replicas service Load Balancer IP
      //
      // Default: `""`
      withLoadBalancerIP(loadBalancerIP): { replica+: { service+: { loadBalancerIP: loadBalancerIP } } },
      // Redis(R) replicas service Load Balancer sources
      withLoadBalancerSourceRanges(loadBalancerSourceRanges): { replica+: { service+: { loadBalancerSourceRanges: if std.isArray(v=loadBalancerSourceRanges) then loadBalancerSourceRanges else [loadBalancerSourceRanges] } } },
      // Redis(R) replicas service Load Balancer sources
      //
      // **Note:** This function appends passed data to existing values
      withLoadBalancerSourceRangesMixin(loadBalancerSourceRanges): { replica+: { service+: { loadBalancerSourceRanges+: if std.isArray(v=loadBalancerSourceRanges) then loadBalancerSourceRanges else [loadBalancerSourceRanges] } } },
      withNodePorts(nodePorts): { replica+: { service+: { nodePorts: nodePorts } } },
      // **Note:** This function merges passed data with existing values
      withNodePortsMixin(nodePorts): { replica+: { service+: { nodePorts+: nodePorts } } },
      withPorts(ports): { replica+: { service+: { ports: ports } } },
      // **Note:** This function merges passed data with existing values
      withPortsMixin(ports): { replica+: { service+: { ports+: ports } } },
      // Session Affinity for Kubernetes service, can be "None" or "ClientIP"
      //
      // Default: `"None"`
      withSessionAffinity(sessionAffinity): { replica+: { service+: { sessionAffinity: sessionAffinity } } },
      // Additional settings for the sessionAffinity. Ignored if `replica.service.sessionAffinity` is `None`
      withSessionAffinityConfig(sessionAffinityConfig): { replica+: { service+: { sessionAffinityConfig: sessionAffinityConfig } } },
      // Additional settings for the sessionAffinity. Ignored if `replica.service.sessionAffinity` is `None`
      //
      // **Note:** This function merges passed data with existing values
      withSessionAffinityConfigMixin(sessionAffinityConfig): { replica+: { service+: { sessionAffinityConfig+: sessionAffinityConfig } } },
      // Redis(R) replicas service type
      //
      // Default: `"ClusterIP"`
      withType(type): { replica+: { service+: { type: type } } },
    },
    serviceAccount: {
      // Additional custom annotations for the ServiceAccount
      withAnnotations(annotations): { replica+: { serviceAccount+: { annotations: annotations } } },
      // Additional custom annotations for the ServiceAccount
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { replica+: { serviceAccount+: { annotations+: annotations } } },
      // Whether to auto mount the service account token
      //
      // Default: `false`
      withAutomountServiceAccountToken(automountServiceAccountToken): { replica+: { serviceAccount+: { automountServiceAccountToken: automountServiceAccountToken } } },
      // Specifies whether a ServiceAccount should be created
      //
      // Default: `true`
      withCreate(create): { replica+: { serviceAccount+: { create: create } } },
      // The name of the ServiceAccount to use.
      //
      // Default: `""`
      withName(name): { replica+: { serviceAccount+: { name: name } } },
    },
    startupProbe: {
      // Enable startupProbe on Redis(R) replicas nodes
      //
      // Default: `true`
      withEnabled(enabled): { replica+: { startupProbe+: { enabled: enabled } } },
      // Failure threshold for startupProbe
      //
      // Default: `22`
      withFailureThreshold(failureThreshold): { replica+: { startupProbe+: { failureThreshold: failureThreshold } } },
      // Initial delay seconds for startupProbe
      //
      // Default: `10`
      withInitialDelaySeconds(initialDelaySeconds): { replica+: { startupProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // Period seconds for startupProbe
      //
      // Default: `10`
      withPeriodSeconds(periodSeconds): { replica+: { startupProbe+: { periodSeconds: periodSeconds } } },
      // Success threshold for startupProbe
      //
      // Default: `1`
      withSuccessThreshold(successThreshold): { replica+: { startupProbe+: { successThreshold: successThreshold } } },
      // Timeout seconds for startupProbe
      //
      // Default: `5`
      withTimeoutSeconds(timeoutSeconds): { replica+: { startupProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    updateStrategy: {
      // Redis(R) replicas statefulset strategy type
      //
      // Default: `"RollingUpdate"`
      withType(type): { replica+: { updateStrategy+: { type: type } } },
    },
    // Affinity for Redis(R) replicas pods assignment
    withAffinity(affinity): { replica+: { affinity: affinity } },
    // Affinity for Redis(R) replicas pods assignment
    //
    // **Note:** This function merges passed data with existing values
    withAffinityMixin(affinity): { replica+: { affinity+: affinity } },
    // Additional custom annotations for Redis(R) replicas resource
    withAnnotations(annotations): { replica+: { annotations: annotations } },
    // Additional custom annotations for Redis(R) replicas resource
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { replica+: { annotations+: annotations } },
    // Override default container args (useful when using custom images)
    withArgs(args): { replica+: { args: if std.isArray(v=args) then args else [args] } },
    // Override default container args (useful when using custom images)
    //
    // **Note:** This function appends passed data to existing values
    withArgsMixin(args): { replica+: { args+: if std.isArray(v=args) then args else [args] } },
    // Mount Service Account token in pod
    //
    // Default: `false`
    withAutomountServiceAccountToken(automountServiceAccountToken): { replica+: { automountServiceAccountToken: automountServiceAccountToken } },
    withAutoscaling(autoscaling): { replica+: { autoscaling: autoscaling } },
    // **Note:** This function merges passed data with existing values
    withAutoscalingMixin(autoscaling): { replica+: { autoscaling+: autoscaling } },
    // Override default container command (useful when using custom images)
    withCommand(command): { replica+: { command: if std.isArray(v=command) then command else [command] } },
    // Override default container command (useful when using custom images)
    //
    // **Note:** This function appends passed data to existing values
    withCommandMixin(command): { replica+: { command+: if std.isArray(v=command) then command else [command] } },
    // Configuration for Redis(R) replicas nodes
    //
    // Default: `""`
    withConfiguration(configuration): { replica+: { configuration: configuration } },
    withContainerPorts(containerPorts): { replica+: { containerPorts: containerPorts } },
    // **Note:** This function merges passed data with existing values
    withContainerPortsMixin(containerPorts): { replica+: { containerPorts+: containerPorts } },
    withContainerSecurityContext(containerSecurityContext): { replica+: { containerSecurityContext: containerSecurityContext } },
    // **Note:** This function merges passed data with existing values
    withContainerSecurityContextMixin(containerSecurityContext): { replica+: { containerSecurityContext+: containerSecurityContext } },
    // Custom livenessProbe that overrides the default one
    withCustomLivenessProbe(customLivenessProbe): { replica+: { customLivenessProbe: customLivenessProbe } },
    // Custom livenessProbe that overrides the default one
    //
    // **Note:** This function merges passed data with existing values
    withCustomLivenessProbeMixin(customLivenessProbe): { replica+: { customLivenessProbe+: customLivenessProbe } },
    // Custom readinessProbe that overrides the default one
    withCustomReadinessProbe(customReadinessProbe): { replica+: { customReadinessProbe: customReadinessProbe } },
    // Custom readinessProbe that overrides the default one
    //
    // **Note:** This function merges passed data with existing values
    withCustomReadinessProbeMixin(customReadinessProbe): { replica+: { customReadinessProbe+: customReadinessProbe } },
    // Custom startupProbe that overrides the default one
    withCustomStartupProbe(customStartupProbe): { replica+: { customStartupProbe: customStartupProbe } },
    // Custom startupProbe that overrides the default one
    //
    // **Note:** This function merges passed data with existing values
    withCustomStartupProbeMixin(customStartupProbe): { replica+: { customStartupProbe+: customStartupProbe } },
    // Array with Redis(R) commands to disable on replicas nodes
    withDisableCommands(disableCommands): { replica+: { disableCommands: if std.isArray(v=disableCommands) then disableCommands else [disableCommands] } },
    // Array with Redis(R) commands to disable on replicas nodes
    //
    // **Note:** This function appends passed data to existing values
    withDisableCommandsMixin(disableCommands): { replica+: { disableCommands+: if std.isArray(v=disableCommands) then disableCommands else [disableCommands] } },
    // DNS Configuration for Redis(R) replica pods
    withDnsConfig(dnsConfig): { replica+: { dnsConfig: dnsConfig } },
    // DNS Configuration for Redis(R) replica pods
    //
    // **Note:** This function merges passed data with existing values
    withDnsConfigMixin(dnsConfig): { replica+: { dnsConfig+: dnsConfig } },
    // DNS Policy for Redis(R) replica pods
    //
    // Default: `""`
    withDnsPolicy(dnsPolicy): { replica+: { dnsPolicy: dnsPolicy } },
    // Whether information about services should be injected into pod's environment variable
    //
    // Default: `true`
    withEnableServiceLinks(enableServiceLinks): { replica+: { enableServiceLinks: enableServiceLinks } },
    withExternalMaster(externalMaster): { replica+: { externalMaster: externalMaster } },
    // **Note:** This function merges passed data with existing values
    withExternalMasterMixin(externalMaster): { replica+: { externalMaster+: externalMaster } },
    // Array with extra environment variables to add to Redis(R) replicas nodes
    withExtraEnvVars(extraEnvVars): { replica+: { extraEnvVars: if std.isArray(v=extraEnvVars) then extraEnvVars else [extraEnvVars] } },
    // Name of existing ConfigMap containing extra env vars for Redis(R) replicas nodes
    //
    // Default: `""`
    withExtraEnvVarsCM(extraEnvVarsCM): { replica+: { extraEnvVarsCM: extraEnvVarsCM } },
    // Array with extra environment variables to add to Redis(R) replicas nodes
    //
    // **Note:** This function appends passed data to existing values
    withExtraEnvVarsMixin(extraEnvVars): { replica+: { extraEnvVars+: if std.isArray(v=extraEnvVars) then extraEnvVars else [extraEnvVars] } },
    // Name of existing Secret containing extra env vars for Redis(R) replicas nodes
    //
    // Default: `""`
    withExtraEnvVarsSecret(extraEnvVarsSecret): { replica+: { extraEnvVarsSecret: extraEnvVarsSecret } },
    // Array with additional command line flags for Redis(R) replicas
    withExtraFlags(extraFlags): { replica+: { extraFlags: if std.isArray(v=extraFlags) then extraFlags else [extraFlags] } },
    // Array with additional command line flags for Redis(R) replicas
    //
    // **Note:** This function appends passed data to existing values
    withExtraFlagsMixin(extraFlags): { replica+: { extraFlags+: if std.isArray(v=extraFlags) then extraFlags else [extraFlags] } },
    // Optionally specify extra PodSpec for the Redis(R) replicas pod(s)
    withExtraPodSpec(extraPodSpec): { replica+: { extraPodSpec: extraPodSpec } },
    // Optionally specify extra PodSpec for the Redis(R) replicas pod(s)
    //
    // **Note:** This function merges passed data with existing values
    withExtraPodSpecMixin(extraPodSpec): { replica+: { extraPodSpec+: extraPodSpec } },
    // Optionally specify extra list of additional volumeMounts for the Redis(R) replicas container(s)
    withExtraVolumeMounts(extraVolumeMounts): { replica+: { extraVolumeMounts: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // Optionally specify extra list of additional volumeMounts for the Redis(R) replicas container(s)
    //
    // **Note:** This function appends passed data to existing values
    withExtraVolumeMountsMixin(extraVolumeMounts): { replica+: { extraVolumeMounts+: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // Optionally specify extra list of additional volumes for the Redis(R) replicas pod(s)
    withExtraVolumes(extraVolumes): { replica+: { extraVolumes: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // Optionally specify extra list of additional volumes for the Redis(R) replicas pod(s)
    //
    // **Note:** This function appends passed data to existing values
    withExtraVolumesMixin(extraVolumes): { replica+: { extraVolumes+: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    withFips(fips): { replica+: { fips: fips } },
    // **Note:** This function merges passed data with existing values
    withFipsMixin(fips): { replica+: { fips+: fips } },
    // Redis(R) replicas pods host aliases
    withHostAliases(hostAliases): { replica+: { hostAliases: if std.isArray(v=hostAliases) then hostAliases else [hostAliases] } },
    // Redis(R) replicas pods host aliases
    //
    // **Note:** This function appends passed data to existing values
    withHostAliasesMixin(hostAliases): { replica+: { hostAliases+: if std.isArray(v=hostAliases) then hostAliases else [hostAliases] } },
    // Add additional init containers to the Redis(R) replicas pod(s)
    withInitContainers(initContainers): { replica+: { initContainers: if std.isArray(v=initContainers) then initContainers else [initContainers] } },
    // Add additional init containers to the Redis(R) replicas pod(s)
    //
    // **Note:** This function appends passed data to existing values
    withInitContainersMixin(initContainers): { replica+: { initContainers+: if std.isArray(v=initContainers) then initContainers else [initContainers] } },
    // Use either DaemonSet or StatefulSet (default)
    //
    // Default: `"StatefulSet"`
    withKind(kind): { replica+: { kind: kind } },
    // for the Redis(R) replica container(s) to automate configuration before or after startup
    withLifecycleHooks(lifecycleHooks): { replica+: { lifecycleHooks: lifecycleHooks } },
    // for the Redis(R) replica container(s) to automate configuration before or after startup
    //
    // **Note:** This function merges passed data with existing values
    withLifecycleHooksMixin(lifecycleHooks): { replica+: { lifecycleHooks+: lifecycleHooks } },
    withLivenessProbe(livenessProbe): { replica+: { livenessProbe: livenessProbe } },
    // **Note:** This function merges passed data with existing values
    withLivenessProbeMixin(livenessProbe): { replica+: { livenessProbe+: livenessProbe } },
    // How many seconds a pod needs to be ready before killing the next, during update
    //
    // Default: `0`
    withMinReadySeconds(minReadySeconds): { replica+: { minReadySeconds: minReadySeconds } },
    withNodeAffinityPreset(nodeAffinityPreset): { replica+: { nodeAffinityPreset: nodeAffinityPreset } },
    // **Note:** This function merges passed data with existing values
    withNodeAffinityPresetMixin(nodeAffinityPreset): { replica+: { nodeAffinityPreset+: nodeAffinityPreset } },
    // Node labels for Redis(R) replicas pods assignment
    withNodeSelector(nodeSelector): { replica+: { nodeSelector: nodeSelector } },
    // Node labels for Redis(R) replicas pods assignment
    //
    // **Note:** This function merges passed data with existing values
    withNodeSelectorMixin(nodeSelector): { replica+: { nodeSelector+: nodeSelector } },
    withPdb(pdb): { replica+: { pdb: pdb } },
    // **Note:** This function merges passed data with existing values
    withPdbMixin(pdb): { replica+: { pdb+: pdb } },
    withPersistence(persistence): { replica+: { persistence: persistence } },
    // **Note:** This function merges passed data with existing values
    withPersistenceMixin(persistence): { replica+: { persistence+: persistence } },
    withPersistentVolumeClaimRetentionPolicy(persistentVolumeClaimRetentionPolicy): { replica+: { persistentVolumeClaimRetentionPolicy: persistentVolumeClaimRetentionPolicy } },
    // **Note:** This function merges passed data with existing values
    withPersistentVolumeClaimRetentionPolicyMixin(persistentVolumeClaimRetentionPolicy): { replica+: { persistentVolumeClaimRetentionPolicy+: persistentVolumeClaimRetentionPolicy } },
    // Pod affinity preset. Ignored if `replica.affinity` is set. Allowed values: `soft` or `hard`
    //
    // Default: `""`
    withPodAffinityPreset(podAffinityPreset): { replica+: { podAffinityPreset: podAffinityPreset } },
    // Annotations for Redis(R) replicas pods
    withPodAnnotations(podAnnotations): { replica+: { podAnnotations: podAnnotations } },
    // Annotations for Redis(R) replicas pods
    //
    // **Note:** This function merges passed data with existing values
    withPodAnnotationsMixin(podAnnotations): { replica+: { podAnnotations+: podAnnotations } },
    // Pod anti-affinity preset. Ignored if `replica.affinity` is set. Allowed values: `soft` or `hard`
    //
    // Default: `"soft"`
    withPodAntiAffinityPreset(podAntiAffinityPreset): { replica+: { podAntiAffinityPreset: podAntiAffinityPreset } },
    // Extra labels for Redis(R) replicas pods
    withPodLabels(podLabels): { replica+: { podLabels: podLabels } },
    // Extra labels for Redis(R) replicas pods
    //
    // **Note:** This function merges passed data with existing values
    withPodLabelsMixin(podLabels): { replica+: { podLabels+: podLabels } },
    // podManagementPolicy to manage scaling operation of %%MAIN_CONTAINER_NAME%% pods
    //
    // Default: `""`
    withPodManagementPolicy(podManagementPolicy): { replica+: { podManagementPolicy: podManagementPolicy } },
    withPodSecurityContext(podSecurityContext): { replica+: { podSecurityContext: podSecurityContext } },
    // **Note:** This function merges passed data with existing values
    withPodSecurityContextMixin(podSecurityContext): { replica+: { podSecurityContext+: podSecurityContext } },
    // Additional commands to run prior to starting Redis(R) replicas
    withPreExecCmds(preExecCmds): { replica+: { preExecCmds: if std.isArray(v=preExecCmds) then preExecCmds else [preExecCmds] } },
    // Additional commands to run prior to starting Redis(R) replicas
    //
    // **Note:** This function appends passed data to existing values
    withPreExecCmdsMixin(preExecCmds): { replica+: { preExecCmds+: if std.isArray(v=preExecCmds) then preExecCmds else [preExecCmds] } },
    // Redis(R) replicas pods' priorityClassName
    //
    // Default: `""`
    withPriorityClassName(priorityClassName): { replica+: { priorityClassName: priorityClassName } },
    withReadinessProbe(readinessProbe): { replica+: { readinessProbe: readinessProbe } },
    // **Note:** This function merges passed data with existing values
    withReadinessProbeMixin(readinessProbe): { replica+: { readinessProbe+: readinessProbe } },
    // Number of Redis(R) replicas to deploy
    //
    // Default: `3`
    withReplicaCount(replicaCount): { replica+: { replicaCount: replicaCount } },
    // Set container requests and limits for different resources like CPU or memory (essential for production workloads)
    withResources(resources): { replica+: { resources: resources } },
    // Set container requests and limits for different resources like CPU or memory (essential for production workloads)
    //
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { replica+: { resources+: resources } },
    // Set container resources according to one common preset (allowed values: none, nano, micro, small, medium, large, xlarge, 2xlarge). This is ignored if replica.resources is set (replica.resources is recommended for production).
    //
    // Default: `"nano"`
    withResourcesPreset(resourcesPreset): { replica+: { resourcesPreset: resourcesPreset } },
    // The number of old history to retain to allow rollback
    //
    // Default: `10`
    withRevisionHistoryLimit(revisionHistoryLimit): { replica+: { revisionHistoryLimit: revisionHistoryLimit } },
    // Name of the runtime class to be used by replica pod(s)
    //
    // Default: `""`
    withRuntimeClassName(runtimeClassName): { replica+: { runtimeClassName: runtimeClassName } },
    // Alternate scheduler for Redis(R) replicas pods
    //
    // Default: `""`
    withSchedulerName(schedulerName): { replica+: { schedulerName: schedulerName } },
    withService(service): { replica+: { service: service } },
    withServiceAccount(serviceAccount): { replica+: { serviceAccount: serviceAccount } },
    // **Note:** This function merges passed data with existing values
    withServiceAccountMixin(serviceAccount): { replica+: { serviceAccount+: serviceAccount } },
    // **Note:** This function merges passed data with existing values
    withServiceMixin(service): { replica+: { service+: service } },
    // Share a single process namespace between all of the containers in Redis(R) replicas pods
    //
    // Default: `false`
    withShareProcessNamespace(shareProcessNamespace): { replica+: { shareProcessNamespace: shareProcessNamespace } },
    // Add additional sidecar containers to the Redis(R) replicas pod(s)
    withSidecars(sidecars): { replica+: { sidecars: if std.isArray(v=sidecars) then sidecars else [sidecars] } },
    // Add additional sidecar containers to the Redis(R) replicas pod(s)
    //
    // **Note:** This function appends passed data to existing values
    withSidecarsMixin(sidecars): { replica+: { sidecars+: if std.isArray(v=sidecars) then sidecars else [sidecars] } },
    withStartupProbe(startupProbe): { replica+: { startupProbe: startupProbe } },
    // **Note:** This function merges passed data with existing values
    withStartupProbeMixin(startupProbe): { replica+: { startupProbe+: startupProbe } },
    // Integer setting the termination grace period for the redis-replicas pods
    //
    // Default: `30`
    withTerminationGracePeriodSeconds(terminationGracePeriodSeconds): { replica+: { terminationGracePeriodSeconds: terminationGracePeriodSeconds } },
    // Tolerations for Redis(R) replicas pods assignment
    withTolerations(tolerations): { replica+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // Tolerations for Redis(R) replicas pods assignment
    //
    // **Note:** This function appends passed data to existing values
    withTolerationsMixin(tolerations): { replica+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // Spread Constraints for Redis(R) replicas pod assignment
    withTopologySpreadConstraints(topologySpreadConstraints): { replica+: { topologySpreadConstraints: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] } },
    // Spread Constraints for Redis(R) replicas pod assignment
    //
    // **Note:** This function appends passed data to existing values
    withTopologySpreadConstraintsMixin(topologySpreadConstraints): { replica+: { topologySpreadConstraints+: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] } },
    withUpdateStrategy(updateStrategy): { replica+: { updateStrategy: updateStrategy } },
    // **Note:** This function merges passed data with existing values
    withUpdateStrategyMixin(updateStrategy): { replica+: { updateStrategy+: updateStrategy } },
  },
  sentinel: {
    containerPorts: {
      // Container port to open on Redis(R) Sentinel nodes
      //
      // Default: `26379`
      withSentinel(sentinel): { sentinel+: { containerPorts+: { sentinel: sentinel } } },
    },
    containerSecurityContext: {
      capabilities: {
        // Transforms each element using the function f.
        mapDrop(f): { sentinel+: { containerSecurityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } },
        // Set Redis(R) Sentinel containers' Security Context capabilities to drop
        withDrop(drop): { sentinel+: { containerSecurityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } },
        // Set Redis(R) Sentinel containers' Security Context capabilities to drop
        //
        // **Note:** This function appends passed data to existing values
        withDropMixin(drop): { sentinel+: { containerSecurityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } },
      },
      seccompProfile: {
        // Set Redis(R) Sentinel containers' Security Context seccompProfile
        //
        // Default: `"RuntimeDefault"`
        withType(type): { sentinel+: { containerSecurityContext+: { seccompProfile+: { type: type } } } },
      },
      // Set Redis(R) Sentinel containers' Security Context allowPrivilegeEscalation
      //
      // Default: `false`
      withAllowPrivilegeEscalation(allowPrivilegeEscalation): { sentinel+: { containerSecurityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } },
      withCapabilities(capabilities): { sentinel+: { containerSecurityContext+: { capabilities: capabilities } } },
      // **Note:** This function merges passed data with existing values
      withCapabilitiesMixin(capabilities): { sentinel+: { containerSecurityContext+: { capabilities+: capabilities } } },
      // Enabled Redis(R) Sentinel containers' Security Context
      //
      // Default: `true`
      withEnabled(enabled): { sentinel+: { containerSecurityContext+: { enabled: enabled } } },
      // Set container's Security Context read-only root filesystem
      //
      // Default: `true`
      withReadOnlyRootFilesystem(readOnlyRootFilesystem): { sentinel+: { containerSecurityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } } },
      // Set Redis(R) Sentinel containers' Security Context runAsGroup
      //
      // Default: `1001`
      withRunAsGroup(runAsGroup): { sentinel+: { containerSecurityContext+: { runAsGroup: runAsGroup } } },
      // Set Redis(R) Sentinel containers' Security Context runAsNonRoot
      //
      // Default: `true`
      withRunAsNonRoot(runAsNonRoot): { sentinel+: { containerSecurityContext+: { runAsNonRoot: runAsNonRoot } } },
      // Set Redis(R) Sentinel containers' Security Context runAsUser
      //
      // Default: `1001`
      withRunAsUser(runAsUser): { sentinel+: { containerSecurityContext+: { runAsUser: runAsUser } } },
      // [object,nullable] Set SELinux options in container
      withSeLinuxOptions(seLinuxOptions): { sentinel+: { containerSecurityContext+: { seLinuxOptions: seLinuxOptions } } },
      // [object,nullable] Set SELinux options in container
      //
      // **Note:** This function merges passed data with existing values
      withSeLinuxOptionsMixin(seLinuxOptions): { sentinel+: { containerSecurityContext+: { seLinuxOptions+: seLinuxOptions } } },
      withSeccompProfile(seccompProfile): { sentinel+: { containerSecurityContext+: { seccompProfile: seccompProfile } } },
      // **Note:** This function merges passed data with existing values
      withSeccompProfileMixin(seccompProfile): { sentinel+: { containerSecurityContext+: { seccompProfile+: seccompProfile } } },
    },
    externalAccess: {
      service: {
        // Transforms each element using the function f.
        mapLoadBalancerIPs(f): { sentinel+: { externalAccess+: { service+: { loadBalancerIPs: std.map(f, super.loadBalancerIPs) } } } },
        // Transforms each element using the function f.
        mapLoadBalancerSourceRanges(f): { sentinel+: { externalAccess+: { service+: { loadBalancerSourceRanges: std.map(f, super.loadBalancerSourceRanges) } } } },
        // Annotations to add to the services used to expose every Pod of the Redis(R) Cluster
        withAnnotations(annotations): { sentinel+: { externalAccess+: { service+: { annotations: annotations } } } },
        // Annotations to add to the services used to expose every Pod of the Redis(R) Cluster
        //
        // **Note:** This function merges passed data with existing values
        withAnnotationsMixin(annotations): { sentinel+: { externalAccess+: { service+: { annotations+: annotations } } } },
        // Load Balancer class if service type is `LoadBalancer` (optional, cloud specific)
        //
        // Default: `""`
        withLoadBalancerClass(loadBalancerClass): { sentinel+: { externalAccess+: { service+: { loadBalancerClass: loadBalancerClass } } } },
        // Name of annotation to specify fixed IP for the LoadBalancer service
        //
        // Default: `""`
        withLoadBalancerIPAnnotation(loadBalancerIPAnnotation): { sentinel+: { externalAccess+: { service+: { loadBalancerIPAnnotation: loadBalancerIPAnnotation } } } },
        // Array of load balancer IPs for each Redis(R) node. Length must be the same as sentinel.replicaCount
        withLoadBalancerIPs(loadBalancerIPs): { sentinel+: { externalAccess+: { service+: { loadBalancerIPs: if std.isArray(v=loadBalancerIPs) then loadBalancerIPs else [loadBalancerIPs] } } } },
        // Array of load balancer IPs for each Redis(R) node. Length must be the same as sentinel.replicaCount
        //
        // **Note:** This function appends passed data to existing values
        withLoadBalancerIPsMixin(loadBalancerIPs): { sentinel+: { externalAccess+: { service+: { loadBalancerIPs+: if std.isArray(v=loadBalancerIPs) then loadBalancerIPs else [loadBalancerIPs] } } } },
        // Service Load Balancer sources
        withLoadBalancerSourceRanges(loadBalancerSourceRanges): { sentinel+: { externalAccess+: { service+: { loadBalancerSourceRanges: if std.isArray(v=loadBalancerSourceRanges) then loadBalancerSourceRanges else [loadBalancerSourceRanges] } } } },
        // Service Load Balancer sources
        //
        // **Note:** This function appends passed data to existing values
        withLoadBalancerSourceRangesMixin(loadBalancerSourceRanges): { sentinel+: { externalAccess+: { service+: { loadBalancerSourceRanges+: if std.isArray(v=loadBalancerSourceRanges) then loadBalancerSourceRanges else [loadBalancerSourceRanges] } } } },
        // Port for the services used to expose redis-server
        //
        // Default: `6379`
        withRedisPort(redisPort): { sentinel+: { externalAccess+: { service+: { redisPort: redisPort } } } },
        // Port for the services used to expose redis-sentinel
        //
        // Default: `26379`
        withSentinelPort(sentinelPort): { sentinel+: { externalAccess+: { service+: { sentinelPort: sentinelPort } } } },
        // Type for the services used to expose every Pod
        //
        // Default: `"LoadBalancer"`
        withType(type): { sentinel+: { externalAccess+: { service+: { type: type } } } },
      },
      // Enable external access to the Redis
      //
      // Default: `false`
      withEnabled(enabled): { sentinel+: { externalAccess+: { enabled: enabled } } },
      withService(service): { sentinel+: { externalAccess+: { service: service } } },
      // **Note:** This function merges passed data with existing values
      withServiceMixin(service): { sentinel+: { externalAccess+: { service+: service } } },
    },
    externalMaster: {
      // Use external master for bootstrapping
      //
      // Default: `false`
      withEnabled(enabled): { sentinel+: { externalMaster+: { enabled: enabled } } },
      // External master host to bootstrap from
      //
      // Default: `""`
      withHost(host): { sentinel+: { externalMaster+: { host: host } } },
      // Port for Redis service external master host
      //
      // Default: `6379`
      withPort(port): { sentinel+: { externalMaster+: { port: port } } },
    },
    fips: {
      // Configure OpenSSL FIPS mode: '', 'restricted', 'relaxed', 'off'. If empty (""), 'global.defaultFips' would be used
      //
      // Default: `""`
      withOpenssl(openssl): { sentinel+: { fips+: { openssl: openssl } } },
    },
    image: {
      // Transforms each element using the function f.
      mapPullSecrets(f): { sentinel+: { image+: { pullSecrets: std.map(f, super.pullSecrets) } } },
      // Enable image debug mode
      //
      // Default: `false`
      withDebug(debug): { sentinel+: { image+: { debug: debug } } },
      // Redis(R) Sentinel image digest in the way sha256:aa.... Please note this parameter, if set, will override the tag
      //
      // Default: `""`
      withDigest(digest): { sentinel+: { image+: { digest: digest } } },
      // Redis(R) Sentinel image pull policy
      //
      // Default: `"IfNotPresent"`
      withPullPolicy(pullPolicy): { sentinel+: { image+: { pullPolicy: pullPolicy } } },
      // Redis(R) Sentinel image pull secrets
      withPullSecrets(pullSecrets): { sentinel+: { image+: { pullSecrets: if std.isArray(v=pullSecrets) then pullSecrets else [pullSecrets] } } },
      // Redis(R) Sentinel image pull secrets
      //
      // **Note:** This function appends passed data to existing values
      withPullSecretsMixin(pullSecrets): { sentinel+: { image+: { pullSecrets+: if std.isArray(v=pullSecrets) then pullSecrets else [pullSecrets] } } },
      // [default: REGISTRY_NAME] Redis(R) Sentinel image registry
      //
      // Default: `"registry-1.docker.io"`
      withRegistry(registry): { sentinel+: { image+: { registry: registry } } },
      // [default: REPOSITORY_NAME/redis-sentinel] Redis(R) Sentinel image repository
      //
      // Default: `"bitnami/redis-sentinel"`
      withRepository(repository): { sentinel+: { image+: { repository: repository } } },
      // Default: `"latest"`
      withTag(tag): { sentinel+: { image+: { tag: tag } } },
    },
    livenessProbe: {
      // Enable livenessProbe on Redis(R) Sentinel nodes
      //
      // Default: `true`
      withEnabled(enabled): { sentinel+: { livenessProbe+: { enabled: enabled } } },
      // Failure threshold for livenessProbe
      //
      // Default: `6`
      withFailureThreshold(failureThreshold): { sentinel+: { livenessProbe+: { failureThreshold: failureThreshold } } },
      // Initial delay seconds for livenessProbe
      //
      // Default: `20`
      withInitialDelaySeconds(initialDelaySeconds): { sentinel+: { livenessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // Period seconds for livenessProbe
      //
      // Default: `10`
      withPeriodSeconds(periodSeconds): { sentinel+: { livenessProbe+: { periodSeconds: periodSeconds } } },
      // Success threshold for livenessProbe
      //
      // Default: `1`
      withSuccessThreshold(successThreshold): { sentinel+: { livenessProbe+: { successThreshold: successThreshold } } },
      // Timeout seconds for livenessProbe
      //
      // Default: `5`
      withTimeoutSeconds(timeoutSeconds): { sentinel+: { livenessProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    // Transforms each element using the function f.
    mapArgs(f): { sentinel+: { args: std.map(f, super.args) } },
    // Transforms each element using the function f.
    mapCommand(f): { sentinel+: { command: std.map(f, super.command) } },
    // Transforms each element using the function f.
    mapExtraEnvVars(f): { sentinel+: { extraEnvVars: std.map(f, super.extraEnvVars) } },
    // Transforms each element using the function f.
    mapExtraVolumeMounts(f): { sentinel+: { extraVolumeMounts: std.map(f, super.extraVolumeMounts) } },
    // Transforms each element using the function f.
    mapExtraVolumes(f): { sentinel+: { extraVolumes: std.map(f, super.extraVolumes) } },
    // Transforms each element using the function f.
    mapPreExecCmds(f): { sentinel+: { preExecCmds: std.map(f, super.preExecCmds) } },
    masterService: {
      // Transforms each element using the function f.
      mapExtraPorts(f): { sentinel+: { masterService+: { extraPorts: std.map(f, super.extraPorts) } } },
      // Transforms each element using the function f.
      mapLoadBalancerSourceRanges(f): { sentinel+: { masterService+: { loadBalancerSourceRanges: std.map(f, super.loadBalancerSourceRanges) } } },
      nodePorts: {
        // Node port for Redis(R)
        //
        // Default: `""`
        withRedis(redis): { sentinel+: { masterService+: { nodePorts+: { redis: redis } } } },
      },
      ports: {
        // Redis(R) service port for Redis(R)
        //
        // Default: `6379`
        withRedis(redis): { sentinel+: { masterService+: { ports+: { redis: redis } } } },
      },
      // Additional custom annotations for Redis(R) master service
      withAnnotations(annotations): { sentinel+: { masterService+: { annotations: annotations } } },
      // Additional custom annotations for Redis(R) master service
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { sentinel+: { masterService+: { annotations+: annotations } } },
      // Redis(R) master service Cluster IP
      //
      // Default: `""`
      withClusterIP(clusterIP): { sentinel+: { masterService+: { clusterIP: clusterIP } } },
      // Enable master service pointing to the current master (experimental)
      //
      // Default: `false`
      withEnabled(enabled): { sentinel+: { masterService+: { enabled: enabled } } },
      // Redis(R) master service external traffic policy
      //
      // Default: `""`
      withExternalTrafficPolicy(externalTrafficPolicy): { sentinel+: { masterService+: { externalTrafficPolicy: externalTrafficPolicy } } },
      // Extra ports to expose (normally used with the `sidecar` value)
      withExtraPorts(extraPorts): { sentinel+: { masterService+: { extraPorts: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] } } },
      // Extra ports to expose (normally used with the `sidecar` value)
      //
      // **Note:** This function appends passed data to existing values
      withExtraPortsMixin(extraPorts): { sentinel+: { masterService+: { extraPorts+: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] } } },
      // master service Load Balancer class if service type is `LoadBalancer` (optional, cloud specific)
      //
      // Default: `""`
      withLoadBalancerClass(loadBalancerClass): { sentinel+: { masterService+: { loadBalancerClass: loadBalancerClass } } },
      // Redis(R) master service Load Balancer IP
      //
      // Default: `""`
      withLoadBalancerIP(loadBalancerIP): { sentinel+: { masterService+: { loadBalancerIP: loadBalancerIP } } },
      // Redis(R) master service Load Balancer sources
      withLoadBalancerSourceRanges(loadBalancerSourceRanges): { sentinel+: { masterService+: { loadBalancerSourceRanges: if std.isArray(v=loadBalancerSourceRanges) then loadBalancerSourceRanges else [loadBalancerSourceRanges] } } },
      // Redis(R) master service Load Balancer sources
      //
      // **Note:** This function appends passed data to existing values
      withLoadBalancerSourceRangesMixin(loadBalancerSourceRanges): { sentinel+: { masterService+: { loadBalancerSourceRanges+: if std.isArray(v=loadBalancerSourceRanges) then loadBalancerSourceRanges else [loadBalancerSourceRanges] } } },
      withNodePorts(nodePorts): { sentinel+: { masterService+: { nodePorts: nodePorts } } },
      // **Note:** This function merges passed data with existing values
      withNodePortsMixin(nodePorts): { sentinel+: { masterService+: { nodePorts+: nodePorts } } },
      withPorts(ports): { sentinel+: { masterService+: { ports: ports } } },
      // **Note:** This function merges passed data with existing values
      withPortsMixin(ports): { sentinel+: { masterService+: { ports+: ports } } },
      // Session Affinity for Kubernetes service, can be "None" or "ClientIP"
      //
      // Default: `"None"`
      withSessionAffinity(sessionAffinity): { sentinel+: { masterService+: { sessionAffinity: sessionAffinity } } },
      // Additional settings for the sessionAffinity. Ignored if `sentinel.masterService.sessionAffinity` is `None`
      withSessionAffinityConfig(sessionAffinityConfig): { sentinel+: { masterService+: { sessionAffinityConfig: sessionAffinityConfig } } },
      // Additional settings for the sessionAffinity. Ignored if `sentinel.masterService.sessionAffinity` is `None`
      //
      // **Note:** This function merges passed data with existing values
      withSessionAffinityConfigMixin(sessionAffinityConfig): { sentinel+: { masterService+: { sessionAffinityConfig+: sessionAffinityConfig } } },
      // Redis(R) Sentinel master service type
      //
      // Default: `"ClusterIP"`
      withType(type): { sentinel+: { masterService+: { type: type } } },
    },
    persistence: {
      // Transforms each element using the function f.
      mapAccessModes(f): { sentinel+: { persistence+: { accessModes: std.map(f, super.accessModes) } } },
      // Persistent Volume access modes
      withAccessModes(accessModes): { sentinel+: { persistence+: { accessModes: if std.isArray(v=accessModes) then accessModes else [accessModes] } } },
      // Persistent Volume access modes
      //
      // **Note:** This function appends passed data to existing values
      withAccessModesMixin(accessModes): { sentinel+: { persistence+: { accessModes+: if std.isArray(v=accessModes) then accessModes else [accessModes] } } },
      // Additional custom annotations for the PVC
      withAnnotations(annotations): { sentinel+: { persistence+: { annotations: annotations } } },
      // Additional custom annotations for the PVC
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { sentinel+: { persistence+: { annotations+: annotations } } },
      // Custom PVC data source
      withDataSource(dataSource): { sentinel+: { persistence+: { dataSource: dataSource } } },
      // Custom PVC data source
      //
      // **Note:** This function merges passed data with existing values
      withDataSourceMixin(dataSource): { sentinel+: { persistence+: { dataSource+: dataSource } } },
      // Enable persistence on Redis(R) sentinel nodes using Persistent Volume Claims (Experimental)
      //
      // Default: `false`
      withEnabled(enabled): { sentinel+: { persistence+: { enabled: enabled } } },
      // Additional custom labels for the PVC
      withLabels(labels): { sentinel+: { persistence+: { labels: labels } } },
      // Additional custom labels for the PVC
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { sentinel+: { persistence+: { labels+: labels } } },
      // Provide a medium for `emptyDir` volumes.
      //
      // Default: `""`
      withMedium(medium): { sentinel+: { persistence+: { medium: medium } } },
      // Additional labels to match for the PVC
      withSelector(selector): { sentinel+: { persistence+: { selector: selector } } },
      // Additional labels to match for the PVC
      //
      // **Note:** This function merges passed data with existing values
      withSelectorMixin(selector): { sentinel+: { persistence+: { selector+: selector } } },
      // Persistent Volume size
      //
      // Default: `"100Mi"`
      withSize(size): { sentinel+: { persistence+: { size: size } } },
      // Set this to enable a size limit for `emptyDir` volumes.
      //
      // Default: `""`
      withSizeLimit(sizeLimit): { sentinel+: { persistence+: { sizeLimit: sizeLimit } } },
      // Persistent Volume storage class
      //
      // Default: `""`
      withStorageClass(storageClass): { sentinel+: { persistence+: { storageClass: storageClass } } },
    },
    persistentVolumeClaimRetentionPolicy: {
      // Controls if and how PVCs are deleted during the lifecycle of a StatefulSet
      //
      // Default: `false`
      withEnabled(enabled): { sentinel+: { persistentVolumeClaimRetentionPolicy+: { enabled: enabled } } },
      // Volume retention behavior that applies when the StatefulSet is deleted
      //
      // Default: `"Retain"`
      withWhenDeleted(whenDeleted): { sentinel+: { persistentVolumeClaimRetentionPolicy+: { whenDeleted: whenDeleted } } },
      // Volume retention behavior when the replica count of the StatefulSet is reduced
      //
      // Default: `"Retain"`
      withWhenScaled(whenScaled): { sentinel+: { persistentVolumeClaimRetentionPolicy+: { whenScaled: whenScaled } } },
    },
    readinessProbe: {
      // Enable readinessProbe on Redis(R) Sentinel nodes
      //
      // Default: `true`
      withEnabled(enabled): { sentinel+: { readinessProbe+: { enabled: enabled } } },
      // Failure threshold for readinessProbe
      //
      // Default: `6`
      withFailureThreshold(failureThreshold): { sentinel+: { readinessProbe+: { failureThreshold: failureThreshold } } },
      // Initial delay seconds for readinessProbe
      //
      // Default: `20`
      withInitialDelaySeconds(initialDelaySeconds): { sentinel+: { readinessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // Period seconds for readinessProbe
      //
      // Default: `5`
      withPeriodSeconds(periodSeconds): { sentinel+: { readinessProbe+: { periodSeconds: periodSeconds } } },
      // Success threshold for readinessProbe
      //
      // Default: `1`
      withSuccessThreshold(successThreshold): { sentinel+: { readinessProbe+: { successThreshold: successThreshold } } },
      // Timeout seconds for readinessProbe
      //
      // Default: `1`
      withTimeoutSeconds(timeoutSeconds): { sentinel+: { readinessProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    service: {
      headless: {
        // Transforms each element using the function f.
        mapExtraPorts(f): { sentinel+: { service+: { headless+: { extraPorts: std.map(f, super.extraPorts) } } } },
        // Annotations for the headless service.
        withAnnotations(annotations): { sentinel+: { service+: { headless+: { annotations: annotations } } } },
        // Annotations for the headless service.
        //
        // **Note:** This function merges passed data with existing values
        withAnnotationsMixin(annotations): { sentinel+: { service+: { headless+: { annotations+: annotations } } } },
        // Optionally specify extra ports to expose for the headless service.
        withExtraPorts(extraPorts): { sentinel+: { service+: { headless+: { extraPorts: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] } } } },
        // Optionally specify extra ports to expose for the headless service.
        //
        // **Note:** This function appends passed data to existing values
        withExtraPortsMixin(extraPorts): { sentinel+: { service+: { headless+: { extraPorts+: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] } } } },
      },
      // Transforms each element using the function f.
      mapExtraPorts(f): { sentinel+: { service+: { extraPorts: std.map(f, super.extraPorts) } } },
      // Transforms each element using the function f.
      mapLoadBalancerSourceRanges(f): { sentinel+: { service+: { loadBalancerSourceRanges: std.map(f, super.loadBalancerSourceRanges) } } },
      nodePorts: {
        // Node port for Redis(R)
        //
        // Default: `""`
        withRedis(redis): { sentinel+: { service+: { nodePorts+: { redis: redis } } } },
        // Node port for Sentinel
        //
        // Default: `""`
        withSentinel(sentinel): { sentinel+: { service+: { nodePorts+: { sentinel: sentinel } } } },
      },
      ports: {
        // Redis(R) service port for Redis(R)
        //
        // Default: `6379`
        withRedis(redis): { sentinel+: { service+: { ports+: { redis: redis } } } },
        // Redis(R) service port for Redis(R) Sentinel
        //
        // Default: `26379`
        withSentinel(sentinel): { sentinel+: { service+: { ports+: { sentinel: sentinel } } } },
      },
      // Additional custom annotations for Redis(R) Sentinel service
      withAnnotations(annotations): { sentinel+: { service+: { annotations: annotations } } },
      // Additional custom annotations for Redis(R) Sentinel service
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { sentinel+: { service+: { annotations+: annotations } } },
      // Redis(R) Sentinel service Cluster IP
      //
      // Default: `""`
      withClusterIP(clusterIP): { sentinel+: { service+: { clusterIP: clusterIP } } },
      // Enable master service pointing to the current master (experimental)
      //
      // Default: `false`
      withCreateMaster(createMaster): { sentinel+: { service+: { createMaster: createMaster } } },
      // Redis(R) Sentinel service external traffic policy
      //
      // Default: `"Cluster"`
      withExternalTrafficPolicy(externalTrafficPolicy): { sentinel+: { service+: { externalTrafficPolicy: externalTrafficPolicy } } },
      // Extra ports to expose (normally used with the `sidecar` value)
      withExtraPorts(extraPorts): { sentinel+: { service+: { extraPorts: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] } } },
      // Extra ports to expose (normally used with the `sidecar` value)
      //
      // **Note:** This function appends passed data to existing values
      withExtraPortsMixin(extraPorts): { sentinel+: { service+: { extraPorts+: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] } } },
      withHeadless(headless): { sentinel+: { service+: { headless: headless } } },
      // **Note:** This function merges passed data with existing values
      withHeadlessMixin(headless): { sentinel+: { service+: { headless+: headless } } },
      // sentinel service Load Balancer class if service type is `LoadBalancer` (optional, cloud specific)
      //
      // Default: `""`
      withLoadBalancerClass(loadBalancerClass): { sentinel+: { service+: { loadBalancerClass: loadBalancerClass } } },
      // Redis(R) Sentinel service Load Balancer IP
      //
      // Default: `""`
      withLoadBalancerIP(loadBalancerIP): { sentinel+: { service+: { loadBalancerIP: loadBalancerIP } } },
      // Redis(R) Sentinel service Load Balancer sources
      withLoadBalancerSourceRanges(loadBalancerSourceRanges): { sentinel+: { service+: { loadBalancerSourceRanges: if std.isArray(v=loadBalancerSourceRanges) then loadBalancerSourceRanges else [loadBalancerSourceRanges] } } },
      // Redis(R) Sentinel service Load Balancer sources
      //
      // **Note:** This function appends passed data to existing values
      withLoadBalancerSourceRangesMixin(loadBalancerSourceRanges): { sentinel+: { service+: { loadBalancerSourceRanges+: if std.isArray(v=loadBalancerSourceRanges) then loadBalancerSourceRanges else [loadBalancerSourceRanges] } } },
      withNodePorts(nodePorts): { sentinel+: { service+: { nodePorts: nodePorts } } },
      // **Note:** This function merges passed data with existing values
      withNodePortsMixin(nodePorts): { sentinel+: { service+: { nodePorts+: nodePorts } } },
      withPorts(ports): { sentinel+: { service+: { ports: ports } } },
      // **Note:** This function merges passed data with existing values
      withPortsMixin(ports): { sentinel+: { service+: { ports+: ports } } },
      // Session Affinity for Kubernetes service, can be "None" or "ClientIP"
      //
      // Default: `"None"`
      withSessionAffinity(sessionAffinity): { sentinel+: { service+: { sessionAffinity: sessionAffinity } } },
      // Additional settings for the sessionAffinity. Ignored if `sentinel.service.sessionAffinity` is `None`
      withSessionAffinityConfig(sessionAffinityConfig): { sentinel+: { service+: { sessionAffinityConfig: sessionAffinityConfig } } },
      // Additional settings for the sessionAffinity. Ignored if `sentinel.service.sessionAffinity` is `None`
      //
      // **Note:** This function merges passed data with existing values
      withSessionAffinityConfigMixin(sessionAffinityConfig): { sentinel+: { service+: { sessionAffinityConfig+: sessionAffinityConfig } } },
      // Redis(R) Sentinel service type
      //
      // Default: `"ClusterIP"`
      withType(type): { sentinel+: { service+: { type: type } } },
    },
    startupProbe: {
      // Enable startupProbe on Redis(R) Sentinel nodes
      //
      // Default: `true`
      withEnabled(enabled): { sentinel+: { startupProbe+: { enabled: enabled } } },
      // Failure threshold for startupProbe
      //
      // Default: `22`
      withFailureThreshold(failureThreshold): { sentinel+: { startupProbe+: { failureThreshold: failureThreshold } } },
      // Initial delay seconds for startupProbe
      //
      // Default: `10`
      withInitialDelaySeconds(initialDelaySeconds): { sentinel+: { startupProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // Period seconds for startupProbe
      //
      // Default: `10`
      withPeriodSeconds(periodSeconds): { sentinel+: { startupProbe+: { periodSeconds: periodSeconds } } },
      // Success threshold for startupProbe
      //
      // Default: `1`
      withSuccessThreshold(successThreshold): { sentinel+: { startupProbe+: { successThreshold: successThreshold } } },
      // Timeout seconds for startupProbe
      //
      // Default: `5`
      withTimeoutSeconds(timeoutSeconds): { sentinel+: { startupProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    // Additional custom annotations for Redis(R) Sentinel resource
    withAnnotations(annotations): { sentinel+: { annotations: annotations } },
    // Additional custom annotations for Redis(R) Sentinel resource
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { sentinel+: { annotations+: annotations } },
    // Override default container args (useful when using custom images)
    withArgs(args): { sentinel+: { args: if std.isArray(v=args) then args else [args] } },
    // Override default container args (useful when using custom images)
    //
    // **Note:** This function appends passed data to existing values
    withArgsMixin(args): { sentinel+: { args+: if std.isArray(v=args) then args else [args] } },
    // Automate cluster recovery in cases where the last replica is not considered a good replica and Sentinel won't automatically failover to it.
    //
    // Default: `false`
    withAutomateClusterRecovery(automateClusterRecovery): { sentinel+: { automateClusterRecovery: automateClusterRecovery } },
    // Override default container command (useful when using custom images)
    withCommand(command): { sentinel+: { command: if std.isArray(v=command) then command else [command] } },
    // Override default container command (useful when using custom images)
    //
    // **Note:** This function appends passed data to existing values
    withCommandMixin(command): { sentinel+: { command+: if std.isArray(v=command) then command else [command] } },
    // Configuration for Redis(R) Sentinel nodes
    //
    // Default: `""`
    withConfiguration(configuration): { sentinel+: { configuration: configuration } },
    withContainerPorts(containerPorts): { sentinel+: { containerPorts: containerPorts } },
    // **Note:** This function merges passed data with existing values
    withContainerPortsMixin(containerPorts): { sentinel+: { containerPorts+: containerPorts } },
    withContainerSecurityContext(containerSecurityContext): { sentinel+: { containerSecurityContext: containerSecurityContext } },
    // **Note:** This function merges passed data with existing values
    withContainerSecurityContextMixin(containerSecurityContext): { sentinel+: { containerSecurityContext+: containerSecurityContext } },
    // Custom livenessProbe that overrides the default one
    withCustomLivenessProbe(customLivenessProbe): { sentinel+: { customLivenessProbe: customLivenessProbe } },
    // Custom livenessProbe that overrides the default one
    //
    // **Note:** This function merges passed data with existing values
    withCustomLivenessProbeMixin(customLivenessProbe): { sentinel+: { customLivenessProbe+: customLivenessProbe } },
    // Custom readinessProbe that overrides the default one
    withCustomReadinessProbe(customReadinessProbe): { sentinel+: { customReadinessProbe: customReadinessProbe } },
    // Custom readinessProbe that overrides the default one
    //
    // **Note:** This function merges passed data with existing values
    withCustomReadinessProbeMixin(customReadinessProbe): { sentinel+: { customReadinessProbe+: customReadinessProbe } },
    // Custom startupProbe that overrides the default one
    withCustomStartupProbe(customStartupProbe): { sentinel+: { customStartupProbe: customStartupProbe } },
    // Custom startupProbe that overrides the default one
    //
    // **Note:** This function merges passed data with existing values
    withCustomStartupProbeMixin(customStartupProbe): { sentinel+: { customStartupProbe+: customStartupProbe } },
    // Timeout for detecting a Redis(R) node is down
    //
    // Default: `60000`
    withDownAfterMilliseconds(downAfterMilliseconds): { sentinel+: { downAfterMilliseconds: downAfterMilliseconds } },
    // Whether information about services should be injected into pod's environment variable
    //
    // Default: `true`
    withEnableServiceLinks(enableServiceLinks): { sentinel+: { enableServiceLinks: enableServiceLinks } },
    // Use Redis(R) Sentinel on Redis(R) pods.
    //
    // Default: `false`
    withEnabled(enabled): { sentinel+: { enabled: enabled } },
    withExternalAccess(externalAccess): { sentinel+: { externalAccess: externalAccess } },
    // **Note:** This function merges passed data with existing values
    withExternalAccessMixin(externalAccess): { sentinel+: { externalAccess+: externalAccess } },
    withExternalMaster(externalMaster): { sentinel+: { externalMaster: externalMaster } },
    // **Note:** This function merges passed data with existing values
    withExternalMasterMixin(externalMaster): { sentinel+: { externalMaster+: externalMaster } },
    // Array with extra environment variables to add to Redis(R) Sentinel nodes
    withExtraEnvVars(extraEnvVars): { sentinel+: { extraEnvVars: if std.isArray(v=extraEnvVars) then extraEnvVars else [extraEnvVars] } },
    // Name of existing ConfigMap containing extra env vars for Redis(R) Sentinel nodes
    //
    // Default: `""`
    withExtraEnvVarsCM(extraEnvVarsCM): { sentinel+: { extraEnvVarsCM: extraEnvVarsCM } },
    // Array with extra environment variables to add to Redis(R) Sentinel nodes
    //
    // **Note:** This function appends passed data to existing values
    withExtraEnvVarsMixin(extraEnvVars): { sentinel+: { extraEnvVars+: if std.isArray(v=extraEnvVars) then extraEnvVars else [extraEnvVars] } },
    // Name of existing Secret containing extra env vars for Redis(R) Sentinel nodes
    //
    // Default: `""`
    withExtraEnvVarsSecret(extraEnvVarsSecret): { sentinel+: { extraEnvVarsSecret: extraEnvVarsSecret } },
    // Optionally specify extra PodSpec for the Redis(R) Sentinel pod(s)
    withExtraPodSpec(extraPodSpec): { sentinel+: { extraPodSpec: extraPodSpec } },
    // Optionally specify extra PodSpec for the Redis(R) Sentinel pod(s)
    //
    // **Note:** This function merges passed data with existing values
    withExtraPodSpecMixin(extraPodSpec): { sentinel+: { extraPodSpec+: extraPodSpec } },
    // Optionally specify extra list of additional volumeMounts for the Redis(R) Sentinel container(s)
    withExtraVolumeMounts(extraVolumeMounts): { sentinel+: { extraVolumeMounts: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // Optionally specify extra list of additional volumeMounts for the Redis(R) Sentinel container(s)
    //
    // **Note:** This function appends passed data to existing values
    withExtraVolumeMountsMixin(extraVolumeMounts): { sentinel+: { extraVolumeMounts+: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // Optionally specify extra list of additional volumes for the Redis(R) Sentinel
    withExtraVolumes(extraVolumes): { sentinel+: { extraVolumes: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // Optionally specify extra list of additional volumes for the Redis(R) Sentinel
    //
    // **Note:** This function appends passed data to existing values
    withExtraVolumesMixin(extraVolumes): { sentinel+: { extraVolumes+: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // Timeout for performing a election failover
    //
    // Default: `180000`
    withFailoverTimeout(failoverTimeout): { sentinel+: { failoverTimeout: failoverTimeout } },
    withFips(fips): { sentinel+: { fips: fips } },
    // **Note:** This function merges passed data with existing values
    withFipsMixin(fips): { sentinel+: { fips+: fips } },
    // Amount of time to allow before get_sentinel_master_info() times out.
    //
    // Default: `90`
    withGetMasterTimeout(getMasterTimeout): { sentinel+: { getMasterTimeout: getMasterTimeout } },
    withImage(image): { sentinel+: { image: image } },
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { sentinel+: { image+: image } },
    // for the Redis(R) sentinel container(s) to automate configuration before or after startup
    withLifecycleHooks(lifecycleHooks): { sentinel+: { lifecycleHooks: lifecycleHooks } },
    // for the Redis(R) sentinel container(s) to automate configuration before or after startup
    //
    // **Note:** This function merges passed data with existing values
    withLifecycleHooksMixin(lifecycleHooks): { sentinel+: { lifecycleHooks+: lifecycleHooks } },
    withLivenessProbe(livenessProbe): { sentinel+: { livenessProbe: livenessProbe } },
    // **Note:** This function merges passed data with existing values
    withLivenessProbeMixin(livenessProbe): { sentinel+: { livenessProbe+: livenessProbe } },
    withMasterService(masterService): { sentinel+: { masterService: masterService } },
    // **Note:** This function merges passed data with existing values
    withMasterServiceMixin(masterService): { sentinel+: { masterService+: masterService } },
    // Master set name
    //
    // Default: `"mymaster"`
    withMasterSet(masterSet): { sentinel+: { masterSet: masterSet } },
    // Number of replicas that can be reconfigured in parallel to use the new master after a failover
    //
    // Default: `1`
    withParallelSyncs(parallelSyncs): { sentinel+: { parallelSyncs: parallelSyncs } },
    withPersistence(persistence): { sentinel+: { persistence: persistence } },
    // **Note:** This function merges passed data with existing values
    withPersistenceMixin(persistence): { sentinel+: { persistence+: persistence } },
    withPersistentVolumeClaimRetentionPolicy(persistentVolumeClaimRetentionPolicy): { sentinel+: { persistentVolumeClaimRetentionPolicy: persistentVolumeClaimRetentionPolicy } },
    // **Note:** This function merges passed data with existing values
    withPersistentVolumeClaimRetentionPolicyMixin(persistentVolumeClaimRetentionPolicy): { sentinel+: { persistentVolumeClaimRetentionPolicy+: persistentVolumeClaimRetentionPolicy } },
    // Additional commands to run prior to starting Redis(R) Sentinel
    withPreExecCmds(preExecCmds): { sentinel+: { preExecCmds: if std.isArray(v=preExecCmds) then preExecCmds else [preExecCmds] } },
    // Additional commands to run prior to starting Redis(R) Sentinel
    //
    // **Note:** This function appends passed data to existing values
    withPreExecCmdsMixin(preExecCmds): { sentinel+: { preExecCmds+: if std.isArray(v=preExecCmds) then preExecCmds else [preExecCmds] } },
    // Sentinel Quorum
    //
    // Default: `2`
    withQuorum(quorum): { sentinel+: { quorum: quorum } },
    withReadinessProbe(readinessProbe): { sentinel+: { readinessProbe: readinessProbe } },
    // **Note:** This function merges passed data with existing values
    withReadinessProbeMixin(readinessProbe): { sentinel+: { readinessProbe+: readinessProbe } },
    // Whether the Redis(R) master container waits for the failover at shutdown (in addition to the Redis(R) Sentinel container).
    //
    // Default: `true`
    withRedisShutdownWaitFailover(redisShutdownWaitFailover): { sentinel+: { redisShutdownWaitFailover: redisShutdownWaitFailover } },
    // Wait for data full sync on replicas before marking them as ready (experimental)
    //
    // Default: `false`
    withReplicaSyncCheck(replicaSyncCheck): { sentinel+: { replicaSyncCheck: replicaSyncCheck } },
    // Set container requests and limits for different resources like CPU or memory (essential for production workloads)
    withResources(resources): { sentinel+: { resources: resources } },
    // Set container requests and limits for different resources like CPU or memory (essential for production workloads)
    //
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { sentinel+: { resources+: resources } },
    // Set container resources according to one common preset (allowed values: none, nano, micro, small, medium, large, xlarge, 2xlarge). This is ignored if sentinel.resources is set (sentinel.resources is recommended for production).
    //
    // Default: `"nano"`
    withResourcesPreset(resourcesPreset): { sentinel+: { resourcesPreset: resourcesPreset } },
    withService(service): { sentinel+: { service: service } },
    // **Note:** This function merges passed data with existing values
    withServiceMixin(service): { sentinel+: { service+: service } },
    withStartupProbe(startupProbe): { sentinel+: { startupProbe: startupProbe } },
    // **Note:** This function merges passed data with existing values
    withStartupProbeMixin(startupProbe): { sentinel+: { startupProbe+: startupProbe } },
    // Integer setting the termination grace period for the redis-node pods
    //
    // Default: `30`
    withTerminationGracePeriodSeconds(terminationGracePeriodSeconds): { sentinel+: { terminationGracePeriodSeconds: terminationGracePeriodSeconds } },
  },
  serviceAccount: {
    // Additional custom annotations for the ServiceAccount
    withAnnotations(annotations): { serviceAccount+: { annotations: annotations } },
    // Additional custom annotations for the ServiceAccount
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { serviceAccount+: { annotations+: annotations } },
    // Whether to auto mount the service account token
    //
    // Default: `false`
    withAutomountServiceAccountToken(automountServiceAccountToken): { serviceAccount+: { automountServiceAccountToken: automountServiceAccountToken } },
    // Specifies whether a ServiceAccount should be created
    //
    // Default: `true`
    withCreate(create): { serviceAccount+: { create: create } },
    // The name of the ServiceAccount to use.
    //
    // Default: `""`
    withName(name): { serviceAccount+: { name: name } },
  },
  serviceBindings: {
    // Create secret for service binding (Experimental)
    //
    // Default: `false`
    withEnabled(enabled): { serviceBindings+: { enabled: enabled } },
  },
  sysctl: {
    fips: {
      // Configure OpenSSL FIPS mode: '', 'restricted', 'relaxed', 'off'. If empty (""), 'global.defaultFips' would be used
      //
      // Default: `""`
      withOpenssl(openssl): { sysctl+: { fips+: { openssl: openssl } } },
    },
    image: {
      // Transforms each element using the function f.
      mapPullSecrets(f): { sysctl+: { image+: { pullSecrets: std.map(f, super.pullSecrets) } } },
      // OS Shell + Utility image digest in the way sha256:aa.... Please note this parameter, if set, will override the tag
      //
      // Default: `""`
      withDigest(digest): { sysctl+: { image+: { digest: digest } } },
      // OS Shell + Utility image pull policy
      //
      // Default: `"IfNotPresent"`
      withPullPolicy(pullPolicy): { sysctl+: { image+: { pullPolicy: pullPolicy } } },
      // OS Shell + Utility image pull secrets
      withPullSecrets(pullSecrets): { sysctl+: { image+: { pullSecrets: if std.isArray(v=pullSecrets) then pullSecrets else [pullSecrets] } } },
      // OS Shell + Utility image pull secrets
      //
      // **Note:** This function appends passed data to existing values
      withPullSecretsMixin(pullSecrets): { sysctl+: { image+: { pullSecrets+: if std.isArray(v=pullSecrets) then pullSecrets else [pullSecrets] } } },
      // [default: REGISTRY_NAME] OS Shell + Utility image registry
      //
      // Default: `"registry-1.docker.io"`
      withRegistry(registry): { sysctl+: { image+: { registry: registry } } },
      // [default: REPOSITORY_NAME/os-shell] OS Shell + Utility image repository
      //
      // Default: `"bitnami/os-shell"`
      withRepository(repository): { sysctl+: { image+: { repository: repository } } },
      // Default: `"latest"`
      withTag(tag): { sysctl+: { image+: { tag: tag } } },
    },
    // Transforms each element using the function f.
    mapCommand(f): { sysctl+: { command: std.map(f, super.command) } },
    // Override default init-sysctl container command (useful when using custom images)
    withCommand(command): { sysctl+: { command: if std.isArray(v=command) then command else [command] } },
    // Override default init-sysctl container command (useful when using custom images)
    //
    // **Note:** This function appends passed data to existing values
    withCommandMixin(command): { sysctl+: { command+: if std.isArray(v=command) then command else [command] } },
    // Enable init container to modify Kernel settings
    //
    // Default: `false`
    withEnabled(enabled): { sysctl+: { enabled: enabled } },
    withFips(fips): { sysctl+: { fips: fips } },
    // **Note:** This function merges passed data with existing values
    withFipsMixin(fips): { sysctl+: { fips+: fips } },
    withImage(image): { sysctl+: { image: image } },
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { sysctl+: { image+: image } },
    // Mount the host `/sys` folder to `/host-sys`
    //
    // Default: `false`
    withMountHostSys(mountHostSys): { sysctl+: { mountHostSys: mountHostSys } },
    // Set container requests and limits for different resources like CPU or memory (essential for production workloads)
    withResources(resources): { sysctl+: { resources: resources } },
    // Set container requests and limits for different resources like CPU or memory (essential for production workloads)
    //
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { sysctl+: { resources+: resources } },
    // Set container resources according to one common preset (allowed values: none, nano, micro, small, medium, large, xlarge, 2xlarge). This is ignored if sysctl.resources is set (sysctl.resources is recommended for production).
    //
    // Default: `"nano"`
    withResourcesPreset(resourcesPreset): { sysctl+: { resourcesPreset: resourcesPreset } },
  },
  tls: {
    // Require clients to authenticate
    //
    // Default: `true`
    withAuthClients(authClients): { tls+: { authClients: authClients } },
    // Enable autogenerated certificates
    //
    // Default: `false`
    withAutoGenerated(autoGenerated): { tls+: { autoGenerated: autoGenerated } },
    // CA Certificate filename
    //
    // Default: `""`
    withCertCAFilename(certCAFilename): { tls+: { certCAFilename: certCAFilename } },
    // Certificate filename
    //
    // Default: `""`
    withCertFilename(certFilename): { tls+: { certFilename: certFilename } },
    // Certificate Key filename
    //
    // Default: `""`
    withCertKeyFilename(certKeyFilename): { tls+: { certKeyFilename: certKeyFilename } },
    // DEPRECATED. Use existingSecret instead.
    //
    // Default: `""`
    withCertificatesSecret(certificatesSecret): { tls+: { certificatesSecret: certificatesSecret } },
    // File containing DH params (in order to support DH based ciphers)
    //
    // Default: `""`
    withDhParamsFilename(dhParamsFilename): { tls+: { dhParamsFilename: dhParamsFilename } },
    // Enable TLS traffic
    //
    // Default: `false`
    withEnabled(enabled): { tls+: { enabled: enabled } },
    // The name of the existing secret that contains the TLS certificates
    //
    // Default: `""`
    withExistingSecret(existingSecret): { tls+: { existingSecret: existingSecret } },
  },
  useExternalDNS: {
    // Extra annotations to be utilized when `external-dns` is enabled.
    withAdditionalAnnotations(additionalAnnotations): { useExternalDNS+: { additionalAnnotations: additionalAnnotations } },
    // Extra annotations to be utilized when `external-dns` is enabled.
    //
    // **Note:** This function merges passed data with existing values
    withAdditionalAnnotationsMixin(additionalAnnotations): { useExternalDNS+: { additionalAnnotations+: additionalAnnotations } },
    // The annotation key utilized when `external-dns` is enabled. Setting this to `false` will disable annotations.
    //
    // Default: `"external-dns.alpha.kubernetes.io/"`
    withAnnotationKey(annotationKey): { useExternalDNS+: { annotationKey: annotationKey } },
    // Enable various syntax that would enable external-dns to work.  Note this requires a working installation of `external-dns` to be usable.
    //
    // Default: `false`
    withEnabled(enabled): { useExternalDNS+: { enabled: enabled } },
    // The DNS suffix utilized when `external-dns` is enabled.  Note that we prepend the suffix with the full name of the release.
    //
    // Default: `""`
    withSuffix(suffix): { useExternalDNS+: { suffix: suffix } },
  },
  volumePermissions: {
    containerSecurityContext: {
      // Set init container's Security Context runAsUser
      //
      // Default: `0`
      withRunAsUser(runAsUser): { volumePermissions+: { containerSecurityContext+: { runAsUser: runAsUser } } },
      // [object,nullable] Set SELinux options in container
      withSeLinuxOptions(seLinuxOptions): { volumePermissions+: { containerSecurityContext+: { seLinuxOptions: seLinuxOptions } } },
      // [object,nullable] Set SELinux options in container
      //
      // **Note:** This function merges passed data with existing values
      withSeLinuxOptionsMixin(seLinuxOptions): { volumePermissions+: { containerSecurityContext+: { seLinuxOptions+: seLinuxOptions } } },
    },
    fips: {
      // Configure OpenSSL FIPS mode: '', 'restricted', 'relaxed', 'off'. If empty (""), 'global.defaultFips' would be used
      //
      // Default: `""`
      withOpenssl(openssl): { volumePermissions+: { fips+: { openssl: openssl } } },
    },
    image: {
      // Transforms each element using the function f.
      mapPullSecrets(f): { volumePermissions+: { image+: { pullSecrets: std.map(f, super.pullSecrets) } } },
      // OS Shell + Utility image digest in the way sha256:aa.... Please note this parameter, if set, will override the tag
      //
      // Default: `""`
      withDigest(digest): { volumePermissions+: { image+: { digest: digest } } },
      // OS Shell + Utility image pull policy
      //
      // Default: `"IfNotPresent"`
      withPullPolicy(pullPolicy): { volumePermissions+: { image+: { pullPolicy: pullPolicy } } },
      // OS Shell + Utility image pull secrets
      withPullSecrets(pullSecrets): { volumePermissions+: { image+: { pullSecrets: if std.isArray(v=pullSecrets) then pullSecrets else [pullSecrets] } } },
      // OS Shell + Utility image pull secrets
      //
      // **Note:** This function appends passed data to existing values
      withPullSecretsMixin(pullSecrets): { volumePermissions+: { image+: { pullSecrets+: if std.isArray(v=pullSecrets) then pullSecrets else [pullSecrets] } } },
      // [default: REGISTRY_NAME] OS Shell + Utility image registry
      //
      // Default: `"registry-1.docker.io"`
      withRegistry(registry): { volumePermissions+: { image+: { registry: registry } } },
      // [default: REPOSITORY_NAME/os-shell] OS Shell + Utility image repository
      //
      // Default: `"bitnami/os-shell"`
      withRepository(repository): { volumePermissions+: { image+: { repository: repository } } },
      // Default: `"latest"`
      withTag(tag): { volumePermissions+: { image+: { tag: tag } } },
    },
    // Transforms each element using the function f.
    mapExtraEnvVars(f): { volumePermissions+: { extraEnvVars: std.map(f, super.extraEnvVars) } },
    withContainerSecurityContext(containerSecurityContext): { volumePermissions+: { containerSecurityContext: containerSecurityContext } },
    // **Note:** This function merges passed data with existing values
    withContainerSecurityContextMixin(containerSecurityContext): { volumePermissions+: { containerSecurityContext+: containerSecurityContext } },
    // Enable init container that changes the owner/group of the PV mount point to `runAsUser:fsGroup`
    //
    // Default: `false`
    withEnabled(enabled): { volumePermissions+: { enabled: enabled } },
    // Array with extra environment variables to add to volume permissions init container.
    withExtraEnvVars(extraEnvVars): { volumePermissions+: { extraEnvVars: if std.isArray(v=extraEnvVars) then extraEnvVars else [extraEnvVars] } },
    // Array with extra environment variables to add to volume permissions init container.
    //
    // **Note:** This function appends passed data to existing values
    withExtraEnvVarsMixin(extraEnvVars): { volumePermissions+: { extraEnvVars+: if std.isArray(v=extraEnvVars) then extraEnvVars else [extraEnvVars] } },
    withFips(fips): { volumePermissions+: { fips: fips } },
    // **Note:** This function merges passed data with existing values
    withFipsMixin(fips): { volumePermissions+: { fips+: fips } },
    withImage(image): { volumePermissions+: { image: image } },
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { volumePermissions+: { image+: image } },
    // Set container requests and limits for different resources like CPU or memory (essential for production workloads)
    withResources(resources): { volumePermissions+: { resources: resources } },
    // Set container requests and limits for different resources like CPU or memory (essential for production workloads)
    //
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { volumePermissions+: { resources+: resources } },
    // Set container resources according to one common preset (allowed values: none, nano, micro, small, medium, large, xlarge, 2xlarge). This is ignored if volumePermissions.resources is set (volumePermissions.resources is recommended for production).
    //
    // Default: `"nano"`
    withResourcesPreset(resourcesPreset): { volumePermissions+: { resourcesPreset: resourcesPreset } },
  },
  // Redis(R) architecture. Allowed values: `standalone` or `replication`
  //
  // Default: `"replication"`
  withArchitecture(architecture): { architecture: architecture },
  withAuth(auth): { auth: auth },
  // **Note:** This function merges passed data with existing values
  withAuthMixin(auth): { auth+: auth },
  // Kubernetes cluster domain name
  //
  // Default: `"cluster.local"`
  withClusterDomain(clusterDomain): { clusterDomain: clusterDomain },
  // Values of the `common` subchart.
  withCommon(common): { common: common },
  // Annotations to add to all deployed objects
  withCommonAnnotations(commonAnnotations): { commonAnnotations: commonAnnotations },
  // Annotations to add to all deployed objects
  //
  // **Note:** This function merges passed data with existing values
  withCommonAnnotationsMixin(commonAnnotations): { commonAnnotations+: commonAnnotations },
  // [string] Common configuration to be added into the ConfigMap
  //
  // Default: `"# Enable ReJSON y Redisearch\nloadmodule /opt/bitnami/redis/lib/redis/modules/redisearch.so\nloadmodule /opt/bitnami/re...`
  withCommonConfiguration(commonConfiguration): { commonConfiguration: commonConfiguration },
  // Labels to add to all deployed objects
  withCommonLabels(commonLabels): { commonLabels: commonLabels },
  // Labels to add to all deployed objects
  //
  // **Note:** This function merges passed data with existing values
  withCommonLabelsMixin(commonLabels): { commonLabels+: commonLabels },
  // Values of the `common` subchart.
  //
  // **Note:** This function merges passed data with existing values
  withCommonMixin(common): { common+: common },
  // Enable checksum annotations used to trigger rolling updates when ConfigMap(s) change
  //
  // Default: `true`
  withConfigmapChecksumAnnotations(configmapChecksumAnnotations): { configmapChecksumAnnotations: configmapChecksumAnnotations },
  withDiagnosticMode(diagnosticMode): { diagnosticMode: diagnosticMode },
  // **Note:** This function merges passed data with existing values
  withDiagnosticModeMixin(diagnosticMode): { diagnosticMode+: diagnosticMode },
  // The name of an existing ConfigMap with your custom configuration for Redis(R) nodes
  //
  // Default: `""`
  withExistingConfigmap(existingConfigmap): { existingConfigmap: existingConfigmap },
  // Array of extra objects to deploy with the release
  withExtraDeploy(extraDeploy): { extraDeploy: if std.isArray(v=extraDeploy) then extraDeploy else [extraDeploy] },
  // Array of extra objects to deploy with the release
  //
  // **Note:** This function appends passed data to existing values
  withExtraDeployMixin(extraDeploy): { extraDeploy+: if std.isArray(v=extraDeploy) then extraDeploy else [extraDeploy] },
  // String to fully override common.names.fullname
  //
  // Default: `""`
  withFullnameOverride(fullnameOverride): { fullnameOverride: fullnameOverride },
  withGlobal(global): { global: global },
  // **Note:** This function merges passed data with existing values
  withGlobalMixin(global): { global+: global },
  withImage(image): { image: image },
  // **Note:** This function merges passed data with existing values
  withImageMixin(image): { image+: image },
  // Override Kubernetes version
  //
  // Default: `""`
  withKubeVersion(kubeVersion): { kubeVersion: kubeVersion },
  withKubectl(kubectl): { kubectl: kubectl },
  // **Note:** This function merges passed data with existing values
  withKubectlMixin(kubectl): { kubectl+: kubectl },
  withMaster(master): { master: master },
  // **Note:** This function merges passed data with existing values
  withMasterMixin(master): { master+: master },
  withMetrics(metrics): { metrics: metrics },
  // **Note:** This function merges passed data with existing values
  withMetricsMixin(metrics): { metrics+: metrics },
  // String to partially override common.names.fullname
  //
  // Default: `""`
  withNameOverride(nameOverride): { nameOverride: nameOverride },
  // Failure threshold for internal hostnames resolution
  //
  // Default: `5`
  withNameResolutionThreshold(nameResolutionThreshold): { nameResolutionThreshold: nameResolutionThreshold },
  // Timeout seconds between probes for internal hostnames resolution
  //
  // Default: `5`
  withNameResolutionTimeout(nameResolutionTimeout): { nameResolutionTimeout: nameResolutionTimeout },
  // String to fully override common.names.namespace
  //
  // Default: `""`
  withNamespaceOverride(namespaceOverride): { namespaceOverride: namespaceOverride },
  withNetworkPolicy(networkPolicy): { networkPolicy: networkPolicy },
  // **Note:** This function merges passed data with existing values
  withNetworkPolicyMixin(networkPolicy): { networkPolicy+: networkPolicy },
  // DEPRECATED Please use `master.pdb` and `replica.pdb` values instead
  withPdb(pdb): { pdb: pdb },
  // DEPRECATED Please use `master.pdb` and `replica.pdb` values instead
  //
  // **Note:** This function merges passed data with existing values
  withPdbMixin(pdb): { pdb+: pdb },
  withPodSecurityPolicy(podSecurityPolicy): { podSecurityPolicy: podSecurityPolicy },
  // **Note:** This function merges passed data with existing values
  withPodSecurityPolicyMixin(podSecurityPolicy): { podSecurityPolicy+: podSecurityPolicy },
  withRbac(rbac): { rbac: rbac },
  // **Note:** This function merges passed data with existing values
  withRbacMixin(rbac): { rbac+: rbac },
  withReplica(replica): { replica: replica },
  // **Note:** This function merges passed data with existing values
  withReplicaMixin(replica): { replica+: replica },
  // Annotations to add to secret
  withSecretAnnotations(secretAnnotations): { secretAnnotations: secretAnnotations },
  // Annotations to add to secret
  //
  // **Note:** This function merges passed data with existing values
  withSecretAnnotationsMixin(secretAnnotations): { secretAnnotations+: secretAnnotations },
  // Enable checksum annotations used to trigger rolling updates when Secret(s) change
  //
  // Default: `true`
  withSecretChecksumAnnotations(secretChecksumAnnotations): { secretChecksumAnnotations: secretChecksumAnnotations },
  withSentinel(sentinel): { sentinel: sentinel },
  // **Note:** This function merges passed data with existing values
  withSentinelMixin(sentinel): { sentinel+: sentinel },
  withServiceAccount(serviceAccount): { serviceAccount: serviceAccount },
  // **Note:** This function merges passed data with existing values
  withServiceAccountMixin(serviceAccount): { serviceAccount+: serviceAccount },
  withServiceBindings(serviceBindings): { serviceBindings: serviceBindings },
  // **Note:** This function merges passed data with existing values
  withServiceBindingsMixin(serviceBindings): { serviceBindings+: serviceBindings },
  withSysctl(sysctl): { sysctl: sysctl },
  // **Note:** This function merges passed data with existing values
  withSysctlMixin(sysctl): { sysctl+: sysctl },
  withTls(tls): { tls: tls },
  // **Note:** This function merges passed data with existing values
  withTlsMixin(tls): { tls+: tls },
  withUseExternalDNS(useExternalDNS): { useExternalDNS: useExternalDNS },
  // **Note:** This function merges passed data with existing values
  withUseExternalDNSMixin(useExternalDNS): { useExternalDNS+: useExternalDNS },
  // Use hostnames internally when announcing replication. If false, the hostname will be resolved to an IP address
  //
  // Default: `true`
  withUseHostnames(useHostnames): { useHostnames: useHostnames },
  withVolumePermissions(volumePermissions): { volumePermissions: volumePermissions },
  // **Note:** This function merges passed data with existing values
  withVolumePermissionsMixin(volumePermissions): { volumePermissions+: volumePermissions },
}
