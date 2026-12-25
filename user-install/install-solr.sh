#!/bin/bash
# fate: kubernetes-applications — official k8s install procedure on the official page;
# stays in user-install/ until the category's work (E4 decision 2026-12-25, option i)


function install_solr_binaries {
  local version=${1:-"$SOLR_VERSION"}
  local version=${version:-"8.1.0"}

  [[ ! -d "${DOWNLOADS}" ]] && mkdir -p "${DOWNLOADS}"
  pushd "${DOWNLOADS}"
  [[ ! -f solr-${version}.tgz ]] \
    && wget http://archive.apache.org/dist/lucene/solr/${version}/solr-${version}.tgz
  popd
  
  local tools=${TOOLS_HOME:=$HOME/tools}

  [[ ! -d $tools ]] && mkdir -p $tools
  pushd $tools \
    && tar -xf "${DOWNLOADS}"/solr-${version}.tgz

  echo $tools/solr-${version}
}

function install_solr {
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
