if command -q lsd
  function ls --wraps lsd
    command lsd $argv
  end

  function la --wraps "lsd -Al"
    command lsd -Al $argv
  end

  function ltr --wraps "lsd --tree"
    command lsd --tree $argv
  end
end

