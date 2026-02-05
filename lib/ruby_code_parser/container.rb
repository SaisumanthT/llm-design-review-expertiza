require 'dry-container'

class RubyCodeParser
  # Container provides dependency injection for the analysis pipeline
  #
  # This is optional - the Facade provides a simpler interface that
  # doesn't require manual container configuration.
  class Container
    extend Dry::Container::Mixin

    # Parser
    register 'parser', -> { RubyCodeParser::Parser.new }

    # Semantic Model Builder
    register 'semantic_builder', -> {
      RubyCodeParser::SemanticModelBuilder.new
    }

    # Detectors
    register 'detectors.srp', -> {
      RubyCodeParser::Detectors::SRPDetector.new
    }

    register 'detectors.law_of_demeter', -> {
      RubyCodeParser::Detectors::LawOfDemeterDetector.new
    }

    register 'detectors.information_expert', -> {
      RubyCodeParser::Detectors::InformationExpertDetector.new
    }

    register 'detectors.overuse_class_methods', -> {
      RubyCodeParser::Detectors::OveruseClassMethodsDetector.new
    }

    # Detector Pipeline with all detectors
    register 'detector_pipeline', -> {
      detectors = [
        self['detectors.srp'],
        self['detectors.law_of_demeter'],
        self['detectors.information_expert'],
        self['detectors.overuse_class_methods']
      ]
      RubyCodeParser::DetectorPipeline.new(detectors: detectors)
    }

    # Validation Strategies
    register 'strategies.validation.srp', -> {
      RubyCodeParser::Strategies::Validation::SRPValidationStrategy.new
    }

    register 'strategies.validation.law_of_demeter', -> {
      RubyCodeParser::Strategies::Validation::LawOfDemeterValidationStrategy.new
    }

    register 'strategies.validation.information_expert', -> {
      RubyCodeParser::Strategies::Validation::InformationExpertValidationStrategy.new
    }

    register 'strategies.validation.overuse_class_methods', -> {
      RubyCodeParser::Strategies::Validation::OveruseClassMethodsValidationStrategy.new
    }

    # Analyzer with all validation strategies
    register 'analyzer', -> {
      strategies = {
        SRP: self['strategies.validation.srp'],
        LAW_OF_DEMETER: self['strategies.validation.law_of_demeter'],
        INFORMATION_EXPERT: self['strategies.validation.information_expert'],
        OVERUSE_CLASS_METHODS: self['strategies.validation.overuse_class_methods']
      }
      RubyCodeParser::Analyzer.new(validation_strategies: strategies)
    }

    # Reporter
    register 'reporter', -> { RubyCodeParser::Reporter.new }

    # Facade (convenience - uses above components)
    register 'facade', -> { RubyCodeParser::Facade.new }
  end
end
