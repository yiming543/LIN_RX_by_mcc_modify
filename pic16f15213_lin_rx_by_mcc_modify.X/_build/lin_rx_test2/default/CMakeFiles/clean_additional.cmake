# Additional clean files
cmake_minimum_required(VERSION 3.16)

if("${CONFIG}" STREQUAL "" OR "${CONFIG}" STREQUAL "")
  file(REMOVE_RECURSE
  "D:\\yiming\\00work\\lin_rx_test2.X\\out\\lin_rx_test2\\default.cmf"
  "D:\\yiming\\00work\\lin_rx_test2.X\\out\\lin_rx_test2\\default.hex"
  "D:\\yiming\\00work\\lin_rx_test2.X\\out\\lin_rx_test2\\default.hxl"
  "D:\\yiming\\00work\\lin_rx_test2.X\\out\\lin_rx_test2\\default.mum"
  "D:\\yiming\\00work\\lin_rx_test2.X\\out\\lin_rx_test2\\default.o"
  "D:\\yiming\\00work\\lin_rx_test2.X\\out\\lin_rx_test2\\default.sdb"
  "D:\\yiming\\00work\\lin_rx_test2.X\\out\\lin_rx_test2\\default.sym"
  )
endif()
