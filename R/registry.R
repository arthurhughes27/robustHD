# Internal registry of supported methods and parameters
.robustHD_registry <- list(

  # -----------------------------
  # Supported methods
  # -----------------------------
  methods = c("dearseq", "qusage"),

  # -----------------------------
  # Global parameters
  # -----------------------------
  global = list(
    p_adjust = list(
      allowed = c("BH", "BY", "holm", "hochberg", "hommel", "bonferroni"),
      default = "BH",
      description = "Multiple testing correction method"
    ),
    alpha = list(
      allowed = c(0.001, 0.01, 0.05, 0.1),
      default = 0.05,
      description = "Significance threshold"
    )
  ),

  # -----------------------------
  # Preprocessing parameters
  # -----------------------------
  preprocessing = list(
    transform = list(
      allowed = c("none", "log2", "log2cpm", "vst"),
      default = "none",
      description = "Transformation applied to expression data"
    ),
    filter_low_expr = list(
      allowed = c(TRUE, FALSE),
      default = TRUE,
      description = "Filter low-expression features"
    ),
    impute_missing = list(
      allowed = c("none", "mean", "median"),
      default = "none",
      description = "Missing value imputation strategy"
    )
  ),

  # -----------------------------
  # Method-specific parameters
  # -----------------------------
  method = list(

    dearseq = list(
      which_test = list(
        allowed = c("asymptotic", "permutation"),
        default = "asymptotic",
        description = "Type of test used in dearseq"
      ),
      n_perm = list(
        allowed = c(500L, 1000L, 2000L),
        default = 1000L,
        description = "Number of permutations (if permutation test)"
      ),
      preprocessed = list(
        allowed = c(TRUE, FALSE),
        default = TRUE,
        description = "Whether input data is already normalised"
      )
    ),

    qusage = list(
      var.equal = list(
        allowed = c(TRUE, FALSE),
        default = FALSE,
        description = "Assume equal variance between groups"
      ),
      filter.genes = list(
        allowed = c(TRUE, FALSE),
        default = TRUE,
        description = "Apply gene filtering step"
      ),
      n.points = list(
        allowed = c(1024L, 2048L, 4096L, 8192L),
        default = 4096L,
        description = "Resolution of PDF approximation"
      )
    )

  )
)