#
# To learn more about a Podspec see http://guides.cocoapods.org/syntax/podspec.html
#
Pod::Spec.new do |s|
  s.name             = 'record_mp3_plus'
  s.version          = '1.6.0'
  s.summary          = 'A new Flutter plugin.'
  s.description      = <<-DESC
A new Flutter plugin.
                       DESC
  s.homepage         = 'http://example.com'
  s.license          = { :file => '../LICENSE' }
  s.author           = { 'Your Company' => 'email@example.com' }
  s.source           = { :path => '.' }
  # Every file under Classes/Fat-Lame is a symlink into ../lame_3.99.5_libmp3lame at the
  # package root, so Android and iOS share one copy of the LAME source. They're symlinked
  # file-by-file (not one directory symlink) because CocoaPods builds its whole file list
  # with a single recursive glob from the podspec root, and that glob does not descend
  # into a symlinked *directory* -- only symlinked files survive the recursive scan.
  s.source_files = 'Classes/**/*'
  # LAME's SSE routines are x86-only and are left out of the build, matching the
  # file list in android/src/main/jni/CMakeLists.txt.
  s.exclude_files = 'Classes/Fat-Lame/vector/xmm_quantize_sub.c'
  # Only the plugin's own headers belong in the module umbrella. LAME's internal
  # headers stay project-private so they don't leak into consumers.
  s.public_header_files = 'Classes/*.h', 'Classes/Recorder/*.h'
  s.dependency 'Flutter'
  s.swift_version = '5.0'
  s.pod_target_xcconfig = {
    'DEFINES_MODULE' => 'YES',
    # LAME is compiled from source alongside the plugin, so Xcode produces slices
    # for whichever SDK and architecture is being built
    'HEADER_SEARCH_PATHS' => '"$(PODS_TARGET_SRCROOT)/Classes/Fat-Lame"',
    'GCC_PREPROCESSOR_DEFINITIONS' => '$(inherited) STDC_HEADERS=1',
  }

  s.ios.deployment_target = '12.0'
  s.frameworks = 'AVFoundation'
end

