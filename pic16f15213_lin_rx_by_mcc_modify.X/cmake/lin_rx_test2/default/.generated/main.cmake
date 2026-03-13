include("${CMAKE_CURRENT_LIST_DIR}/rule.cmake")
include("${CMAKE_CURRENT_LIST_DIR}/file.cmake")

set(lin_rx_test2_default_library_list )

# Handle files with suffix (s|as|asm|AS|ASM|As|aS|Asm), for group default-XC8
if(lin_rx_test2_default_default_XC8_FILE_TYPE_assemble)
add_library(lin_rx_test2_default_default_XC8_assemble OBJECT ${lin_rx_test2_default_default_XC8_FILE_TYPE_assemble})
    lin_rx_test2_default_default_XC8_assemble_rule(lin_rx_test2_default_default_XC8_assemble)
    list(APPEND lin_rx_test2_default_library_list "$<TARGET_OBJECTS:lin_rx_test2_default_default_XC8_assemble>")

endif()

# Handle files with suffix S, for group default-XC8
if(lin_rx_test2_default_default_XC8_FILE_TYPE_assemblePreprocess)
add_library(lin_rx_test2_default_default_XC8_assemblePreprocess OBJECT ${lin_rx_test2_default_default_XC8_FILE_TYPE_assemblePreprocess})
    lin_rx_test2_default_default_XC8_assemblePreprocess_rule(lin_rx_test2_default_default_XC8_assemblePreprocess)
    list(APPEND lin_rx_test2_default_library_list "$<TARGET_OBJECTS:lin_rx_test2_default_default_XC8_assemblePreprocess>")

endif()

# Handle files with suffix [cC], for group default-XC8
if(lin_rx_test2_default_default_XC8_FILE_TYPE_compile)
add_library(lin_rx_test2_default_default_XC8_compile OBJECT ${lin_rx_test2_default_default_XC8_FILE_TYPE_compile})
    lin_rx_test2_default_default_XC8_compile_rule(lin_rx_test2_default_default_XC8_compile)
    list(APPEND lin_rx_test2_default_library_list "$<TARGET_OBJECTS:lin_rx_test2_default_default_XC8_compile>")

endif()


# Main target for this project
add_executable(lin_rx_test2_default_image_atG2X3Pb ${lin_rx_test2_default_library_list})

set_target_properties(lin_rx_test2_default_image_atG2X3Pb PROPERTIES
    OUTPUT_NAME "default"
    SUFFIX ".elf"
    ADDITIONAL_CLEAN_FILES "${output_extensions}"
    RUNTIME_OUTPUT_DIRECTORY "${lin_rx_test2_default_output_dir}")
target_link_libraries(lin_rx_test2_default_image_atG2X3Pb PRIVATE ${lin_rx_test2_default_default_XC8_FILE_TYPE_link})

# Add the link options from the rule file.
lin_rx_test2_default_link_rule( lin_rx_test2_default_image_atG2X3Pb)


