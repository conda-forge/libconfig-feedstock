cmake -G Ninja ^
      -DCMAKE_POLICY_VERSION_MINIMUM=3.10 ^
      -DCMAKE_BUILD_TYPE=Release ^
      -DCMAKE_INSTALL_PREFIX=%LIBRARY_PREFIX% ^
      -DCMAKE_PREFIX_PATH=%LIBRARY_PREFIX% ^
      .
if errorlevel 1 exit /b 1

ninja install
if errorlevel 1 exit /b 1

ctest --output-on-failure --no-tests=error
if errorlevel 1 exit /b 1
