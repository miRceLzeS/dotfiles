function cpwd --description "Copy current directory to clipboard"
  pwd | string trim | pbcopy
  echo "$PWD"
end
