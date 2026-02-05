# Data Models for Ruby Code Parser
#
# These structs define the data structures used throughout the analysis pipeline.

# =============================================================================
# Stage 2: Semantic Model (output of SemanticModelBuilder)
# =============================================================================

# Represents a parsed Ruby file with semantic information
class RubyCodeParser
  ProjectFile = Struct.new(
    :path,
    :source,
    :ast,
    :classes,
    :modules,
    keyword_init: true
  )

  # Rich representation of a class/module
  ClassInfo = Struct.new(
    :name,
    :type,              # :class or :module
    :file_path,
    :line_number,
    :end_line,
    :parent_class,
    :included_modules,
    :extended_modules,
    :methods,           # Array of MethodInfo
    :class_methods,     # Array of MethodInfo (self.xxx methods)
    :instance_variables,
    :attr_readers,
    :attr_writers,
    :attr_accessors,
    :instantiations,    # Classes instantiated with .new
    :constants,
    keyword_init: true
  ) do
    def method_count
      (methods&.count || 0) + (class_methods&.count || 0)
    end

    def instance_method_count
      methods&.count || 0
    end

    def class_method_count
      class_methods&.count || 0
    end

    def total_attr_accessors
      (attr_readers&.count || 0) + (attr_writers&.count || 0) + (attr_accessors&.count || 0)
    end

    def public_methods
      (methods || []).select { |m| m.visibility == :public }
    end

    def public_method_ratio
      return 0.0 if method_count.zero?
      public_methods.count.to_f / method_count
    end
  end

  # Detailed method information
  MethodInfo = Struct.new(
    :name,
    :line_number,
    :end_line,
    :visibility,        # :public, :private, :protected
    :is_class_method,
    :parameters,        # Array of parameter names
    :arity,
    :body_source,       # Source code of method body
    :call_chains,       # Array of CallChain structs
    :method_calls,      # Array of method names called
    :instantiations,    # Classes instantiated in this method
    :instance_var_reads,
    :instance_var_writes,
    :local_var_count,
    :external_calls,    # Calls to other objects (not self)
    :conditional_count, # Number of if/unless/case
    :loop_count,        # Number of loops
    :rescue_count,
    :structural_hash,   # Hash for duplicate detection
    keyword_init: true
  ) do
    def complexity_score
      (conditional_count || 0) + (loop_count || 0) + (rescue_count || 0)
    end

    def max_chain_length
      return 0 if call_chains.nil? || call_chains.empty?
      call_chains.map(&:length).max
    end

    def external_access_count
      (external_calls&.count || 0) + (instantiations&.count || 0)
    end

    def local_access_count
      (instance_var_reads&.count || 0) + (instance_var_writes&.count || 0)
    end
  end

  # Represents a method call chain like: user.account.settings.theme
  CallChain = Struct.new(
    :chain,       # Array of method names: ["user", "account", "settings", "theme"]
    :line_number,
    :source,
    keyword_init: true
  ) do
    def length
      chain&.length || 0
    end
  end

  # =============================================================================
  # Stage 3: Detection (output of DetectorPipeline)
  # =============================================================================

  # A potential violation candidate (before validation)
  ViolationCandidate = Struct.new(
    :type,          # Symbol like :SRP, :LAW_OF_DEMETER, :INFORMATION_EXPERT
    :file_path,
    :class_name,
    :method_name,
    :line_number,
    :score,         # 0.0 to 1.0 confidence from heuristic
    :reason,        # Human-readable explanation
    :context,       # Code snippet for context
    :metadata,      # Additional detector-specific data
    keyword_init: true
  ) do
    def to_h
      {
        type: type,
        file: file_path,
        class: class_name,
        method: method_name,
        score: score,
        reason: reason,
        location: { line: line_number },
        context: context,
        metadata: metadata
      }
    end
  end

  # =============================================================================
  # Stage 4: Validation (output of Analyzer)
  # =============================================================================

  # A validated violation (after LLM or heuristic confirmation)
  ValidatedViolation = Struct.new(
    :candidate,
    :is_violation,
    :confidence,
    :justification,
    :suggestion,
    keyword_init: true
  ) do
    def to_h
      candidate.to_h.merge(
        confidence: confidence,
        justification: justification,
        suggestion: suggestion
      )
    end

    def type
      candidate.type
    end

    def file_path
      candidate.file_path
    end
  end
end
