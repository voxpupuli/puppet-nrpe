# frozen_string_literal: true

require 'voxpupuli/acceptance/spec_helper_acceptance'

configure_beaker do |host|
  os_name = fact_on(host, 'os.name')
  if %w[AlmaLinux CentOS Rocky].include?(os_name)
    if fact_on(host, 'os.release.major').to_i >= 8
      install_package(host, 'dnf-plugins-core')
      repo = (os_name != 'CentOS' && fact_on(host, 'os.release.major').to_i < 9) ? 'powertools' : 'crb'
      on host, "dnf config-manager --set-enabled #{repo}"
    end
    install_package(host, 'epel-release')
  end
  if os_name == 'OracleLinux'
    ver = fact_on(host, 'os.release.major')
    install_package(host, "oracle-epel-release-el#{ver}")
    repo = (ver.to_i == 7) ? "ol#{ver}_optional_latest" : "ol#{ver}_codeready_builder"
    on host, "yum-config-manager --enable #{repo}"
  end
end

shared_examples 'an idempotent resource' do
  it 'applies with no errors' do
    apply_manifest(pp, catch_failures: true)
  end

  it 'applies a second time without changes' do
    apply_manifest(pp, catch_changes: true)
  end
end

shared_examples 'the example' do |name|
  let(:pp) do
    path = File.join(File.dirname(__dir__), 'examples', name)
    File.read(path)
  end

  include_examples 'an idempotent resource'
end
