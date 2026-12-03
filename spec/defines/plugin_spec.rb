# frozen_string_literal: true

require 'spec_helper'

describe 'nrpe::plugin' do
  on_supported_os.each do |os, facts|
    context "on #{os}" do
      let :facts do
        facts
      end

      let(:title) { 'check_users' }
      let(:params) do
        {
          ensure: 'present',
          source: 'puppet:///modules/profile/nrpe/check_users',
        }
      end

      let(:platform) do
        case facts[:os]['family']
        when 'Debian'
          {
            file: '/usr/lib/nagios/plugins/check_users',
            package: 'nagios-nrpe-server',
            group: 'root',
          }
        when 'FreeBSD'
          {
            file: '/usr/local/libexec/nagios/check_users',
            package: 'nrpe',
            group: 'wheel',
          }
        when 'Gentoo'
          {
            file: '/usr/lib64/nagios/plugins/check_users',
            package: 'net-analyzer/nrpe',
            group: 'root',
          }
        else
          {
            file: '/usr/lib64/nagios/plugins/check_users',
            package: 'nrpe',
            group: 'root',
          }
        end
      end

      it { is_expected.to compile.with_all_deps }

      it do
        is_expected.to contain_file(platform[:file]).with(
          'ensure' => 'present',
          'source' => 'puppet:///modules/profile/nrpe/check_users',
          'owner'  => 'root',
          'group'  => platform[:group],
          'mode'   => '0755',
        ).that_requires("Package[#{platform[:package]}]")
      end

      context 'with a custom owner, group and mode' do
        let(:params) do
          super().merge(
            owner: 'nagios',
            group: 'nagios',
            file_mode: '0750',
          )
        end

        it do
          is_expected.to contain_file(platform[:file]).with(
            'owner' => 'nagios',
            'group' => 'nagios',
            'mode'  => '0750',
          )
        end
      end

      context 'with content' do
        let(:params) { { content: "#!/bin/sh\necho OK\n" } }

        it { is_expected.to contain_file(platform[:file]).with_content("#!/bin/sh\necho OK\n").without_source }
      end

      context 'with both content and source' do
        let(:params) { { content: 'foo', source: 'puppet:///modules/profile/nrpe/check_users' } }

        it { is_expected.to compile.and_raise_error(%r{Use one of `content` or `source`, not both}) }
      end

      context 'with neither content nor source' do
        let(:params) { {} }

        it { is_expected.to compile.and_raise_error(%r{One of `content` or `source` should be specified}) }
      end

      context 'with ensure absent and no content or source' do
        let(:params) { { ensure: 'absent' } }

        it { is_expected.to contain_file(platform[:file]).with_ensure('absent') }
      end
    end
  end
end
