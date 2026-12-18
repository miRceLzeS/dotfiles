if command -q lsd
  function ls --wraps lsd
    command lsd $argv
  end

  function la --wraps "lsd"
    command lsd -Al $argv
  end

  function ltr --wraps "lsd"
    command lsd --tree -Al $argv
  end

  function lpj --wraps "lsd"
    set -l root (git rev-parse --show-toplevel 2>/dev/null)
    or return 0

    if test "$root" = (pwd -P)
      command lsd --tree -Al --depth 3 $argv
    else
      command lsd --tree -Al $argv
    end
  end
end


