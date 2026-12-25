#!/bin/bash -eu
# fate: kubernetes-applications — official k8s install procedure on the official page;
# stays in user-install/ until the category's work (E4 decision 2026-12-25, option i)


function install_zeppelin_binaries {
  local version=${1:-"$ZEPPELIN_VERSION"}
  local version=${version:-"0.8.2"}

  [[ ! -d "${DOWNLOADS}" ]] && mkdir -p "${DOWNLOADS}"
  pushd "${DOWNLOADS}"
  [[ ! -f zeppelin-${version}-bin-all.tgz ]] \
    && wget http://www-eu.apache.org/dist/zeppelin/zeppelin-${version}/zeppelin-${version}-bin-all.tgz
  popd
  
  local tools=${TOOLS_HOME:=$HOME/tools}

  [[ ! -d $tools ]] && mkdir -p $tools
  pushd $tools \
    && tar -euf "${DOWNLOADS}"/zeppelin-${version}-bin-all.tgz

  echo $tools/zeppelin-${version}-bin-all
}

function install_zeppelin {
  self=$(readlink -f "${BASH_SOURCE[0]}"); dir=$(dirname $self)
  grep -E "^function " $self | grep -F -v "function __" | cut -d' ' -f2 | head -n -1 | while read cmd ;do
    $cmd $*
  done
}


if [ $_ != $0 ] ;then
  # echo "Script is being sourced: list all functions"
  self=$(readlink -f "${BASH_SOURCE[0]}"); dir=$(dirname $self)
  grep -E "^function " $self | grep -F -v "function __" | cut -d' ' -f2 | head -n -1
else
  # echo "Script is a subshell: execute last function"
  self=$(readlink -f "${BASH_SOURCE[0]}"); dir=$(dirname $self)
  cmd=$(grep -E "^function " $self | cut -d' ' -f2 | tail -1)
  $cmd $*
fi
