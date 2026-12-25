#!/usr/bin/env bash
set -e

sudo pacman -Syu

sudo pacman -S --needed \
  base-devel            \
  curl                  \
  wget                  \
  unzip                 \
  git                   \
  less                  \
  tree                  \
  yq                    \
  openssh               \
  wl-clipboard          \
  helix                 \
  openai-codex          \
  openai-codex-voice
