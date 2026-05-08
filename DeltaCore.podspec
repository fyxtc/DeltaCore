Pod::Spec.new do |spec|
  spec.name         = "DeltaCore"
  spec.version      = "0.1"
  spec.summary      = "iOS Emulator Plug-in Framework"
  spec.description  = "iOS framework that powers Delta emulator."
  spec.homepage     = "https://github.com/fyxtc/DeltaCore"
  spec.platform     = :ios, "14.0"
  spec.source       = { :git => "https://github.com/fyxtc/DeltaCore.git" }

  spec.author             = { "Riley Testut" => "riley@rileytestut.com" }
  spec.social_media_url   = "https://twitter.com/rileytestut"
  
  spec.source_files = "DeltaCore/**/*.{h,m,swift}"
  spec.public_header_files = [
    "DeltaCore/DeltaCore.h",
    "DeltaCore/DeltaTypes.h",
    "DeltaCore/Emulator Core/Audio/DLTAMuteSwitchMonitor.h"
  ]
  spec.resource_bundles = {
    "DeltaCore" => ["DeltaCore/**/*.deltamapping"]
  }
  
  spec.dependency "ZIPFoundation"
  
  spec.xcconfig = {
    "SWIFT_ACTIVE_COMPILATION_CONDITIONS" => "STATIC_LIBRARY",
    "OTHER_CFLAGS" => "-DSTATIC_LIBRARY"
  }
  
  spec.script_phase = { :name => 'Copy Swift Header', :script => <<-SCRIPT
target_dir="${BUILT_PRODUCTS_DIR}/Swift Compatibility Header"

mkdir -p "${target_dir}"

find "${TARGET_TEMP_DIR}/Objects-normal" -name "*-Swift.h" -exec cp {} "${target_dir}" \\;
find "${DERIVED_SOURCES_DIR}" -name "*-Swift.h" -exec cp {} "${target_dir}" \\; 2>/dev/null || true
SCRIPT
  }
  
end
