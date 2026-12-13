#!/usr/bin/env ruby
# https://github.com/SenzdettaCore/miko

require "fileutils"

ROOT = ENV.fetch("__root_project__").freeze
OUTPUT = File.join(ROOT, ".docs", "git_history_warning.md").freeze

if ! Dir.exist?(ROOT) then
    printf(
        $stderr,
        "\x1b[1;31m[!] \x1b[0mRoot: \x1b[0;32m%s \x1b[0mnot found!\n",
        ROOT,
    )
    exit(1)
end

CONTENT = <<~MD
    # GIT HISTORY WARNING

    This repository is periodically cleaned up—including Git object pruning, commit history rewrites, and force pushes.

    ## Potential Impacts
    - **Commit Hash (SHA) Changes:** Old commit hashes may change or become unavailable after history cleanup and garbage collection.
    - **Diverged Branches:** Previously cloned local branches may diverge from the remote, causing conflicts when running `git pull`.

    ## Recommendations for Users & Scripts
    - **Do not rely on raw commit hashes** (such as checking out a specific SHA inside automated scripts).
    - If you encounter errors during `git pull` or `git checkout` after a history cleanup, perform a **fresh clone** or force-sync your local copy (`git fetch` followed by `git reset --hard origin/<branch>`).
MD

FileUtils.mkdir_p(File.dirname(OUTPUT))
File.write(OUTPUT, CONTENT.rstrip)

printf(
    "\x1b[0;32m[+] \x1b[0mGenerated: \x1b[0;32m%s\x1b[0m\n",
    OUTPUT.delete_prefix("#{ROOT}/"),
)

# Copyright (c) 2026 Senzdetta