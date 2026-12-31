enum MetricKind {
  uptime,
  messages,
  latency,
}

class MetricModel {
  const MetricModel({
    required this.kind,
    required this.label,
    required this.value,
  });

  final MetricKind kind;
  final String label;
  final String value;
}
