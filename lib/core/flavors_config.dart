enum Flavor { dev, stage, prod }

class FlavorsConfig {
  final Flavor flavor;

  const FlavorsConfig(this.flavor);
}
