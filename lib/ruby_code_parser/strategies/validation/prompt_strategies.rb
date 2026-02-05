class RubyCodeParser
  module Strategies
    module Validation
      # Base class for validation strategies
      class BaseValidationStrategy
        def validate(candidate, llm_client = nil)
          raise NotImplementedError
        end

        protected

        def build_validated_violation(candidate, confidence:, justification:, suggestion:)
          ValidatedViolation.new(
            candidate: candidate,
            is_violation: confidence >= 0.5,
            confidence: confidence,
            justification: justification,
            suggestion: suggestion
          )
        end
      end

      # HeuristicValidationStrategy validates using static analysis scores only
      # No LLM required - uses the detector's confidence score
      class HeuristicValidationStrategy < BaseValidationStrategy
        def initialize(min_confidence: 0.5)
          @min_confidence = min_confidence
        end

        def validate(candidate, _llm_client = nil)
          # Use the heuristic score directly
          confidence = candidate.score || 0.5

          # Cap confidence based on score bands
          confidence = case confidence
                       when 0.9..1.0 then 0.95
                       when 0.7..0.9 then 0.8
                       when 0.5..0.7 then 0.75
                       else 0.6
                       end

          build_validated_violation(
            candidate,
            confidence: confidence,
            justification: "Heuristic fallback confirmation based on strong static signals.",
            suggestion: "Extract collaborators and follow the cited principle."
          )
        end
      end

      # SRPValidationStrategy validates Single Responsibility violations
      class SRPValidationStrategy < BaseValidationStrategy
        def validate(candidate, llm_client = nil)
          # For now, use heuristic validation
          # In the future, this could call an LLM for semantic analysis
          confidence = calculate_confidence(candidate)

          suggestion = case
                       when candidate.reason&.include?('methods')
                         "Consider extracting related methods into separate classes (e.g., Service Objects, Query Objects)."
                       when candidate.reason&.include?('instantiates')
                         "Consider using dependency injection or extracting a factory class."
                       else
                         "Review the class responsibilities and consider splitting into focused classes."
                       end

          build_validated_violation(
            candidate,
            confidence: confidence,
            justification: "Heuristic analysis indicates the class may have multiple responsibilities.",
            suggestion: suggestion
          )
        end

        private

        def calculate_confidence(candidate)
          base = candidate.score || 0.5
          # Boost confidence if multiple signals
          boost = 0.0
          boost += 0.1 if candidate.reason&.include?('methods')
          boost += 0.1 if candidate.reason&.include?('instantiates')
          boost += 0.1 if candidate.reason&.include?('variables')

          [base + boost, 0.95].min
        end
      end

      # LawOfDemeterValidationStrategy validates Law of Demeter violations
      class LawOfDemeterValidationStrategy < BaseValidationStrategy
        def validate(candidate, llm_client = nil)
          confidence = candidate.score || 0.7

          # Chains of 4+ are almost always violations
          if candidate.reason&.match?(/length (\d+)/)
            chain_length = $1.to_i
            confidence = [0.6 + (chain_length - 3) * 0.1, 0.95].min
          end

          build_validated_violation(
            candidate,
            confidence: confidence,
            justification: "Long method chains indicate tight coupling to object internals.",
            suggestion: "Consider adding a delegate method or moving the logic to the appropriate class."
          )
        end
      end

      # InformationExpertValidationStrategy validates Information Expert violations
      class InformationExpertValidationStrategy < BaseValidationStrategy
        def validate(candidate, llm_client = nil)
          confidence = candidate.score || 0.7

          build_validated_violation(
            candidate,
            confidence: confidence,
            justification: "Method appears to have 'feature envy' - it manipulates external state more than its own.",
            suggestion: "Consider moving this method to the class whose data it primarily uses."
          )
        end
      end

      # OveruseClassMethodsValidationStrategy validates class method overuse
      class OveruseClassMethodsValidationStrategy < BaseValidationStrategy
        def validate(candidate, llm_client = nil)
          confidence = candidate.score || 0.6

          build_validated_violation(
            candidate,
            confidence: confidence,
            justification: "High ratio of class methods to instance methods suggests procedural design.",
            suggestion: "Consider refactoring to use instance methods with proper object initialization."
          )
        end
      end
    end
  end
end
