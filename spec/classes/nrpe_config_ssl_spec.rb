# frozen_string_literal: true

require 'spec_helper'

describe 'nrpe::config::ssl' do
  on_supported_os.each do |os, facts|
    context "on #{os}" do
      let :facts do
        facts
      end

      context 'when ssl is being used' do
        let(:pre_condition) do
          'class {\'nrpe\':
            ssl_cert_file_content       => \'cert file content\',
            ssl_privatekey_file_content => Sensitive(\'key file content\'),
            ssl_cacert_file_content     => \'ca cert file content\',
           }'
        end

        it { is_expected.to contain_concat__fragment('nrpe ssl fragment') }

        it do
          is_expected.to contain_concat__fragment('nrpe ssl fragment')
            .with_content(%r{^ssl_version=TLSv1\.2\+$})
            .with_content(%r{^ssl_cipher_list=ECDHE-ECDSA-AES128-GCM-SHA256:ECDHE-RSA-AES128-GCM-SHA256:ECDHE-ECDSA-AES256-GCM-SHA384:ECDHE-RSA-AES256-GCM-SHA384:ECDHE-ECDSA-CHACHA20-POLY1305:ECDHE-RSA-CHACHA20-POLY1305$})
            .with_content(%r{^ssl_client_certs=1$})
            .with_content(%r{^ssl_logging=0x00$})
        end

        case facts[:os]['family']
        when 'FreeBSD'
          it { is_expected.to contain_file('/usr/local/etc/nrpe-ssl').with_ensure('directory') }
          it { is_expected.to contain_file('/usr/local/etc/nrpe-ssl/ca-cert.pem').with_ensure('file').with_content('ca cert file content') }
          it { is_expected.to contain_file('/usr/local/etc/nrpe-ssl/nrpe-cert.pem').with_ensure('file').with_content('cert file content') }
          it { is_expected.to contain_file('/usr/local/etc/nrpe-ssl/nrpe-key.pem').with_ensure('file').with_content(sensitive('key file content')) }
        else
          it { is_expected.to contain_file('/etc/nagios/nrpe-ssl').with_ensure('directory') }
          it { is_expected.to contain_file('/etc/nagios/nrpe-ssl/ca-cert.pem').with_ensure('file').with_content('ca cert file content') }
          it { is_expected.to contain_file('/etc/nagios/nrpe-ssl/nrpe-cert.pem').with_ensure('file').with_content('cert file content') }
          it { is_expected.to contain_file('/etc/nagios/nrpe-ssl/nrpe-key.pem').with_ensure('file').with_content(sensitive('key file content')) }
        end

        case facts[:os]['family']
        when 'FreeBSD'
          it do
            is_expected.to contain_concat__fragment('nrpe ssl fragment')
              .with_content(%r{^ssl_cacert_file=/usr/local/etc/nrpe-ssl/ca-cert\.pem$})
              .with_content(%r{^ssl_cert_file=/usr/local/etc/nrpe-ssl/nrpe-cert\.pem$})
              .with_content(%r{^ssl_privatekey_file=/usr/local/etc/nrpe-ssl/nrpe-key\.pem$})
          end
        else
          it do
            is_expected.to contain_concat__fragment('nrpe ssl fragment')
              .with_content(%r{^ssl_cacert_file=/etc/nagios/nrpe-ssl/ca-cert\.pem$})
              .with_content(%r{^ssl_cert_file=/etc/nagios/nrpe-ssl/nrpe-cert\.pem$})
              .with_content(%r{^ssl_privatekey_file=/etc/nagios/nrpe-ssl/nrpe-key\.pem$})
          end
        end
      end

      context 'with custom ssl parameters' do
        let(:pre_condition) do
          <<~PUPPET
            class { 'nrpe':
              ssl_cert_file_content       => 'cert file content',
              ssl_privatekey_file_content => Sensitive('key file content'),
              ssl_cacert_file_content     => 'ca cert file content',
              ssl_version                 => 'TLSv1.2',
              ssl_ciphers                 => ['ECDHE-RSA-AES256-GCM-SHA384', 'ECDHE-RSA-AES128-GCM-SHA256'],
              ssl_client_certs            => 'require',
              ssl_log_remote_ip           => true,
              ssl_log_cipher              => true,
              nrpe_ssl_dir                => '/etc/nrpe-tls',
            }
          PUPPET
        end

        it do
          is_expected.to contain_concat__fragment('nrpe ssl fragment')
            .with_content(%r{^ssl_version=TLSv1\.2$})
            .with_content(%r{^ssl_cipher_list=ECDHE-RSA-AES256-GCM-SHA384:ECDHE-RSA-AES128-GCM-SHA256$})
            .with_content(%r{^ssl_client_certs=2$})
            .with_content(%r{^ssl_logging=0x0a$})
            .with_content(%r{^ssl_cacert_file=/etc/nrpe-tls/ca-cert\.pem$})
        end

        it { is_expected.to contain_file('/etc/nrpe-tls').with_ensure('directory').with_mode('0750') }
        it { is_expected.to contain_file('/etc/nrpe-tls/nrpe-key.pem').with_mode('0640').with_owner('root') }
      end

      context 'with ssl_version TLSv1.3+' do
        let(:pre_condition) do
          <<~PUPPET
            class { 'nrpe':
              ssl_cert_file_content       => 'cert file content',
              ssl_privatekey_file_content => Sensitive('key file content'),
              ssl_cacert_file_content     => 'ca cert file content',
              ssl_version                 => 'TLSv1.3+',
            }
          PUPPET
        end

        it { is_expected.to contain_concat__fragment('nrpe ssl fragment').with_content(%r{^ssl_version=TLSv1\.3\+$}) }
      end

      context 'with non-Sensitive ssl_privatekey_file_content' do
        let(:pre_condition) do
          <<~PUPPET
            class { 'nrpe':
              ssl_cert_file_content       => 'cert file content',
              ssl_privatekey_file_content => 'key file content',
              ssl_cacert_file_content     => 'ca cert file content',
            }
          PUPPET
        end

        it { is_expected.to compile.and_raise_error(%r{ssl_privatekey_file_content}) }
      end

      context 'with ssl_client_certs no' do
        let(:pre_condition) do
          <<~PUPPET
            class { 'nrpe':
              ssl_cert_file_content       => 'cert file content',
              ssl_privatekey_file_content => Sensitive('key file content'),
              ssl_cacert_file_content     => 'ca cert file content',
              ssl_client_certs            => 'no',
            }
          PUPPET
        end

        it { is_expected.to contain_concat__fragment('nrpe ssl fragment').with_content(%r{^ssl_client_certs=0$}) }
      end
    end
  end
end
