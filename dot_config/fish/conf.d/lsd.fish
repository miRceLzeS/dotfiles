if command -q lsd
  function ls --wraps lsd
    command lsd $argv
  end

  function la --wraps "lsd"
    command lsd --tree -Al --depth 1 $argv
  end

  function ltr --wraps "lsd"
    command lsd --tree -Al --depth 3 $argv
  end
end


