#!/usr/bin/env bash

awk -F',' '{ \
  filename = $1 ".json"; \
  printf \
  "{\n" \
  "  \"elements\": \"minecraft:" $1 "\",\n" \
  "  \"patch\": {\n" \
  "    \"minecraft:max_damage\": " int($2 * 1.5 + 0.5) "\n" \
  "  }\n" \
  "}" \
  > filename; \
  close(filename) \
  }' armor_durability_original.csv
