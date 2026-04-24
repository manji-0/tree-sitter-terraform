{
  "targets": [
    {
      "target_name": "tree_sitter_terraform_binding",
      "include_dirs": [
        "<!(node -p \"require('node-addon-api').include\")",
        "src"
      ],
      "defines": ["NAPI_DISABLE_CPP_EXCEPTIONS"],
      "sources": [
        "bindings/node/binding.cc",
        "src/parser.c",
        "src/scanner.c"
      ],
      "cflags_c": [
        "-std=c11",
        "-fvisibility=hidden"
      ]
    }
  ]
}
