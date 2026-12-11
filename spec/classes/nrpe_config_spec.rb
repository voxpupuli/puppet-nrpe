# frozen_string_literal: true

require 'spec_helper'

describe 'nrpe::config' do
  on_supported_os.each do |os, facts|
    context "on #{os}" do
      let :facts do
        facts
      end

      context 'by default' do
        let(:pre_condition) { 'include nrpe' }

        case facts[:os]['family']
        when 'FreeBSD'
          it { is_expected.to contain_concat('/usr/local/etc/nrpe.cfg') }
        else
          it { is_expected.to contain_concat('/etc/nagios/nrpe.cfg') }
        end

        it { is_expected.to contain_concat__fragment('nrpe main config') }
        it { is_expected.to contain_concat__fragment('nrpe includedir') }
        it { is_expected.to contain_file('nrpe_include_dir').with_ensure('directory') }
        it { is_expected.not_to contain_class('nrpe::config::ssl') }

        it do
          is_expected.to contain_concat__fragment('nrpe main config')
            .with_content(%r{^log_facility=daemon$})
            .with_content(%r{^server_port=5666$})
            .with_content(%r{^listen_queue_size=16$})
            .with_content(%r{^allowed_hosts=127\.0\.0\.1$})
            .with_content(%r{^dont_blame_nrpe=0$})
            .with_content(%r{^debug=0$})
            .with_content(%r{^command_timeout=60$})
            .with_content(%r{^connection_timeout=300$})
            .with_content(%r{^allow_weak_random_seed=1$})
            .without_content(%r{^allow_bash_command_substitution=})
            .without_content(%r{^command_prefix=})
            .without_content(%r{^server_address=})
        end

        case facts[:os]['family']
        when 'Debian'
          it do
            is_expected.to contain_concat__fragment('nrpe main config')
              .with_content(%r{^pid_file=/run/nagios/nrpe\.pid$})
              .with_content(%r{^nrpe_user=nagios$})
              .with_content(%r{^nrpe_group=nagios$})
          end

          it { is_expected.to contain_concat__fragment('nrpe includedir').with_content("include_dir=/etc/nagios/nrpe.d\n") }
        when 'FreeBSD'
          it do
            is_expected.to contain_concat__fragment('nrpe main config')
              .with_content(%r{^pid_file=/var/run/nrpe/nrpe\.pid$})
              .with_content(%r{^nrpe_user=nagios$})
              .with_content(%r{^nrpe_group=nagios$})
          end

          it { is_expected.to contain_concat__fragment('nrpe includedir').with_content("include_dir=/usr/local/etc/nrpe.d\n") }
        when 'RedHat'
          it do
            is_expected.to contain_concat__fragment('nrpe main config')
              .with_content(%r{^pid_file=/var/run/nrpe/nrpe\.pid$})
              .with_content(%r{^nrpe_user=nrpe$})
              .with_content(%r{^nrpe_group=nrpe$})
          end

          it { is_expected.to contain_concat__fragment('nrpe includedir').with_content("include_dir=/etc/nrpe.d\n") }
        end
      end

      context 'when server_address is an IPv4 address' do
        let(:pre_condition) { "class { 'nrpe': server_address => '0.0.0.0' }" }

        it { is_expected.to contain_concat__fragment('nrpe main config').with_content(%r{^server_address=0\.0\.0\.0$}) }
      end

      context 'when server_address is an IPv6 address' do
        let(:pre_condition) { "class { 'nrpe': server_address => '::' }" }

        it { is_expected.to contain_concat__fragment('nrpe main config').with_content(%r{^server_address=::$}) }
      end

      context 'with custom parameters' do
        let(:pre_condition) do
          <<~PUPPET
            class { 'nrpe':
              allowed_hosts                   => ['127.0.0.1', '192.0.2.0/24', 'nagios.example.com'],
              server_address                  => '192.0.2.10',
              server_port                     => 5667,
              log_facility                    => 'local3',
              listen_queue_size               => 32,
              dont_blame_nrpe                 => true,
              command_prefix                  => '/usr/bin/sudo',
              debug                           => true,
              command_timeout                 => 120,
              connection_timeout              => 600,
              allow_weak_random_seed          => false,
              nrpe_user                       => 'monitor',
              nrpe_group                      => 'monitor',
              nrpe_pid_file                   => '/run/monitor/nrpe.pid',
              include_dir                     => '/etc/nrpe.d.custom',
            }
          PUPPET
        end

        it do
          is_expected.to contain_concat__fragment('nrpe main config')
            .with_content(%r{^allowed_hosts=127\.0\.0\.1,192\.0\.2\.0/24,nagios\.example\.com$})
            .with_content(%r{^server_address=192\.0\.2\.10$})
            .with_content(%r{^server_port=5667$})
            .with_content(%r{^log_facility=local3$})
            .with_content(%r{^listen_queue_size=32$})
            .with_content(%r{^dont_blame_nrpe=1$})
            .with_content(%r{^command_prefix=/usr/bin/sudo$})
            .with_content(%r{^debug=1$})
            .with_content(%r{^command_timeout=120$})
            .with_content(%r{^connection_timeout=600$})
            .with_content(%r{^allow_weak_random_seed=0$})
            .with_content(%r{^nrpe_user=monitor$})
            .with_content(%r{^nrpe_group=monitor$})
            .with_content(%r{^pid_file=/run/monitor/nrpe\.pid$})
        end

        it { is_expected.to contain_concat__fragment('nrpe includedir').with_content("include_dir=/etc/nrpe.d.custom\n") }
        it { is_expected.to contain_file('nrpe_include_dir').with_path('/etc/nrpe.d.custom') }
      end

      context 'with purge true' do
        let(:pre_condition) { "class { 'nrpe': purge => true }" }

        it { is_expected.to contain_file('nrpe_include_dir').with_purge(true).with_recurse(true) }
      end

      context 'when ssl is being used' do
        let(:pre_condition) do
          'class {\'nrpe\':
            ssl_cert_file_content       => \'cert file content\',
            ssl_privatekey_file_content => Sensitive(\'key file content\'),
            ssl_cacert_file_content     => \'ca cert file content\',
           }'
        end

        it { is_expected.to contain_class('nrpe::config::ssl') }
      end

      context 'when supplementary_groups set' do
        let(:pre_condition) do
          'class {\'nrpe\':
            supplementary_groups => [\'foo\',\'bar\'],
           }'
        end

        case facts[:os]['family']
        when 'Debian', 'Gentoo', 'FreeBSD'
          it { is_expected.to contain_user('nagios').with_groups(%w[foo bar]) }
        else
          it { is_expected.to contain_user('nrpe').with_groups(%w[foo bar]) }
        end
      end

      describe 'allow_bash_command_substitution' do
        context 'by default' do
          let(:pre_condition) { 'include nrpe' }

          it { is_expected.to contain_concat__fragment('nrpe main config').without_content(%r{^allow_bash_command_substitution=}) }
        end

        context 'when true' do
          let(:pre_condition) { "class { 'nrpe': allow_bash_command_substitution => true }" }

          it { is_expected.to contain_concat__fragment('nrpe main config').with_content(%r{^allow_bash_command_substitution=1$}) }
        end

        context 'when false' do
          let(:pre_condition) { "class { 'nrpe': allow_bash_command_substitution => false }" }

          it { is_expected.to contain_concat__fragment('nrpe main config').with_content(%r{^allow_bash_command_substitution=0$}) }
        end
      end
    end
  end
end
