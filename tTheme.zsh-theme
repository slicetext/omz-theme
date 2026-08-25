ZSH_THEME_GIT_PROMPT_PREFIX="→ %{$FG[002]%}git: (%{$reset_color%}"
ZSH_THEME_GIT_PROMPT_SUFFIX="%{$FG[002]%})%{$reset_color%}"
ZSH_THEME_GIT_PROMPT_DIRTY="%{$FG[001]%}*%{$reset_color%}"
ZSH_THEME_GIT_PROMPT_CLEAN=""
conda_prompt(){
  echo "$FG[006]conda: ($reset_color$CONDA_DEFAULT_ENV$FG[006]) $reset_color"
}
prompt(){
    echo "%(!.# .$ )"
}
name(){
    echo "%{$FG[012]%}%n%{$reset_color%}"
}
location(){
    echo "%{$FG[011]%}%~%{$reset_color%}"
}
PROMPT='$(name) at $(location) $(conda_prompt) $(git_prompt_info)
%{%(?.%{$reset_color%}.%{$FG[001]%})%}↳ %{$reset_color%}$(prompt)'
RPROMPT=''
