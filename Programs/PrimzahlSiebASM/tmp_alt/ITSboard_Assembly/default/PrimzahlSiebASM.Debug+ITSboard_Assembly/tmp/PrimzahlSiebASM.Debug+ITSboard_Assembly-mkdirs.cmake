# Distributed under the OSI-approved BSD 3-Clause License.  See accompanying
# file Copyright.txt or https://cmake.org/licensing for details.

cmake_minimum_required(VERSION 3.5)

file(MAKE_DIRECTORY
  "/Users/arlindmusliu/Documents/TI_Labor/gitProjekte/ITS-BRD-VSC/Programs/PrimzahlSiebASM/tmp/ITSboard_Assembly/default/PrimzahlSiebASM.Debug+ITSboard_Assembly"
  "/Users/arlindmusliu/Documents/TI_Labor/gitProjekte/ITS-BRD-VSC/Programs/PrimzahlSiebASM/tmp/ITSboard_Assembly/default/1"
  "/Users/arlindmusliu/Documents/TI_Labor/gitProjekte/ITS-BRD-VSC/Programs/PrimzahlSiebASM/tmp/ITSboard_Assembly/default/PrimzahlSiebASM.Debug+ITSboard_Assembly"
  "/Users/arlindmusliu/Documents/TI_Labor/gitProjekte/ITS-BRD-VSC/Programs/PrimzahlSiebASM/tmp/ITSboard_Assembly/default/PrimzahlSiebASM.Debug+ITSboard_Assembly/tmp"
  "/Users/arlindmusliu/Documents/TI_Labor/gitProjekte/ITS-BRD-VSC/Programs/PrimzahlSiebASM/tmp/ITSboard_Assembly/default/PrimzahlSiebASM.Debug+ITSboard_Assembly/src/PrimzahlSiebASM.Debug+ITSboard_Assembly-stamp"
  "/Users/arlindmusliu/Documents/TI_Labor/gitProjekte/ITS-BRD-VSC/Programs/PrimzahlSiebASM/tmp/ITSboard_Assembly/default/PrimzahlSiebASM.Debug+ITSboard_Assembly/src"
  "/Users/arlindmusliu/Documents/TI_Labor/gitProjekte/ITS-BRD-VSC/Programs/PrimzahlSiebASM/tmp/ITSboard_Assembly/default/PrimzahlSiebASM.Debug+ITSboard_Assembly/src/PrimzahlSiebASM.Debug+ITSboard_Assembly-stamp"
)

set(configSubDirs )
foreach(subDir IN LISTS configSubDirs)
    file(MAKE_DIRECTORY "/Users/arlindmusliu/Documents/TI_Labor/gitProjekte/ITS-BRD-VSC/Programs/PrimzahlSiebASM/tmp/ITSboard_Assembly/default/PrimzahlSiebASM.Debug+ITSboard_Assembly/src/PrimzahlSiebASM.Debug+ITSboard_Assembly-stamp/${subDir}")
endforeach()
if(cfgdir)
  file(MAKE_DIRECTORY "/Users/arlindmusliu/Documents/TI_Labor/gitProjekte/ITS-BRD-VSC/Programs/PrimzahlSiebASM/tmp/ITSboard_Assembly/default/PrimzahlSiebASM.Debug+ITSboard_Assembly/src/PrimzahlSiebASM.Debug+ITSboard_Assembly-stamp${cfgdir}") # cfgdir has leading slash
endif()
