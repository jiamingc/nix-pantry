{ writers, python3Packages }:
writers.writePython3Bin "captive-portal-handler" {
  libraries = with python3Packages; [
    requests
  ];
  flakeIgnore = [
    "E501"
    "W503"
  ];
} ./captive-portal-handler.py
