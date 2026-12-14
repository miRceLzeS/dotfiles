if command -q nvim
  set -gx EDITOR nvim

  function nv --wraps nvim
    command nvim $argv
  end
end

