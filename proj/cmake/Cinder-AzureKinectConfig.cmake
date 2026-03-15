if( NOT TARGET Cinder-AzureKinect )
	get_filename_component( BLOCK_PATH "${CMAKE_CURRENT_LIST_DIR}/../.." ABSOLUTE )
	get_filename_component( CINDER_PATH "${CMAKE_CURRENT_LIST_DIR}/../../../.." ABSOLUTE )

	# Block source files
	add_library( Cinder-AzureKinect
		${BLOCK_PATH}/src/CinderKinectAzure.cpp
		${BLOCK_PATH}/src/CinderKinectAzureBodyTracking.cpp
		${BLOCK_PATH}/src/CinderKinectAzureGl.cpp
	)

	target_include_directories( Cinder-AzureKinect PUBLIC
		"${BLOCK_PATH}/include"
		"${BLOCK_PATH}/lib/include"
	)
	target_include_directories( Cinder-AzureKinect SYSTEM BEFORE PUBLIC
		"${CINDER_PATH}/include"
	)

	# Imported shared library targets for the bundled Azure Kinect SDK
	set( K4A_LIB_DIR "${BLOCK_PATH}/lib/lib" )

	add_library( k4a::k4a SHARED IMPORTED )
	set_target_properties( k4a::k4a PROPERTIES
		IMPORTED_LOCATION "${K4A_LIB_DIR}/x86_64-linux-gnu/libk4a.so.1.4.1"
		IMPORTED_SONAME "libk4a.so.1.4"
		INTERFACE_INCLUDE_DIRECTORIES "${BLOCK_PATH}/lib/include"
	)

	add_library( k4a::k4arecord SHARED IMPORTED )
	set_target_properties( k4a::k4arecord PROPERTIES
		IMPORTED_LOCATION "${K4A_LIB_DIR}/x86_64-linux-gnu/libk4arecord.so.1.4.1"
		IMPORTED_SONAME "libk4arecord.so.1.4"
		INTERFACE_INCLUDE_DIRECTORIES "${BLOCK_PATH}/lib/include"
	)

	add_library( k4abt::k4abt SHARED IMPORTED )
	set_target_properties( k4abt::k4abt PROPERTIES
		IMPORTED_LOCATION "${K4A_LIB_DIR}/libk4abt.so.1.1.2"
		IMPORTED_SONAME "libk4abt.so.1.1"
		INTERFACE_INCLUDE_DIRECTORIES "${BLOCK_PATH}/lib/include"
	)

	if( NOT TARGET cinder )
		include( "${CINDER_PATH}/proj/cmake/configure.cmake" )
		find_package( cinder REQUIRED PATHS
			"${CINDER_PATH}/${CINDER_LIB_DIRECTORY}"
			"$ENV{CINDER_PATH}/${CINDER_LIB_DIRECTORY}" )
	endif()

	target_link_libraries( Cinder-AzureKinect PRIVATE cinder )
	target_link_libraries( Cinder-AzureKinect PUBLIC
		k4a::k4a
		k4a::k4arecord
		k4abt::k4abt
	)
endif()
