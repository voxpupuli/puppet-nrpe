# Changelog

All notable changes to this project will be documented in this file.
Each new release typically also includes the latest modulesync defaults.
These should not affect the functionality of the module.

## [v7.0.0](https://github.com/voxpupuli/puppet-nrpe/tree/v7.0.0) (2026-12-13)

[Full Changelog](https://github.com/voxpupuli/puppet-nrpe/compare/v6.0.0...v7.0.0)

**Breaking changes:**

- Use intermediate TLS ciphers by default [\#130](https://github.com/voxpupuli/puppet-nrpe/pull/130) ([bwitt](https://github.com/bwitt))
- Default `allow_weak_random_seed` to `false` [\#129](https://github.com/voxpupuli/puppet-nrpe/pull/129) ([bwitt](https://github.com/bwitt))
- Require `Sensitive` for `ssl_privatekey_file_content` [\#127](https://github.com/voxpupuli/puppet-nrpe/pull/127) ([bwitt](https://github.com/bwitt))
- Allow server\_address to be unset to bind on all interfaces [\#118](https://github.com/voxpupuli/puppet-nrpe/pull/118) ([bwitt](https://github.com/bwitt))
- Drop EOL OS: Scientific 7, Debian 11, Ubuntu 18.04/20.04, FreeBSD 13 and EL7 [\#109](https://github.com/voxpupuli/puppet-nrpe/pull/109) ([alaunay](https://github.com/alaunay))
- correct PID for Debian family and update Debian family version in com… [\#97](https://github.com/voxpupuli/puppet-nrpe/pull/97) ([kapouik](https://github.com/kapouik))
- Drop puppet, update openvox minimum version to 8.19 [\#88](https://github.com/voxpupuli/puppet-nrpe/pull/88) ([TheMeier](https://github.com/TheMeier))
- Drop Puppet 6 support [\#72](https://github.com/voxpupuli/puppet-nrpe/pull/72) ([bastelfreak](https://github.com/bastelfreak))
- Allow to run on FreeBSD and update OS versions [\#52](https://github.com/voxpupuli/puppet-nrpe/pull/52) ([kapouik](https://github.com/kapouik))
- Nrpe::Syslogfacility -\> Stdlib::Syslogfacility [\#22](https://github.com/voxpupuli/puppet-nrpe/pull/22) ([bastelfreak](https://github.com/bastelfreak))

**Implemented enhancements:**

- Allow TLSv1.3 and TLSv1.3+ in `ssl_version` [\#128](https://github.com/voxpupuli/puppet-nrpe/pull/128) ([bwitt](https://github.com/bwitt))
- fix\(nrpe::command\): add sudo\_command parameter [\#121](https://github.com/voxpupuli/puppet-nrpe/pull/121) ([alaunay](https://github.com/alaunay))
- Add FreeBSD 15 support [\#112](https://github.com/voxpupuli/puppet-nrpe/pull/112) ([alaunay](https://github.com/alaunay))
- Add Ubuntu 26.04 support [\#111](https://github.com/voxpupuli/puppet-nrpe/pull/111) ([alaunay](https://github.com/alaunay))
- Add OS support for RPM based family \(AlmaLinux, CentOS, OracleLinux, RedHat, Rocky\) [\#110](https://github.com/voxpupuli/puppet-nrpe/pull/110) ([alaunay](https://github.com/alaunay))
- Allow owner and group on command and plugin files [\#108](https://github.com/voxpupuli/puppet-nrpe/pull/108) ([alaunay](https://github.com/alaunay))
- puppetlabs/concat: Allow 10.x [\#105](https://github.com/voxpupuli/puppet-nrpe/pull/105) ([bastelfreak](https://github.com/bastelfreak))
- puppetlabs/stdlib: Allow 10.x [\#104](https://github.com/voxpupuli/puppet-nrpe/pull/104) ([bastelfreak](https://github.com/bastelfreak))
- Update requirements to allow OpenVox 9 [\#103](https://github.com/voxpupuli/puppet-nrpe/pull/103) ([sebastianrakel](https://github.com/sebastianrakel))
- Add support for Debian 12 [\#90](https://github.com/voxpupuli/puppet-nrpe/pull/90) ([smortex](https://github.com/smortex))
- metadata.json: Add OpenVox [\#86](https://github.com/voxpupuli/puppet-nrpe/pull/86) ([jstraw](https://github.com/jstraw))
- Update puppetlabs-concat and fix tests on Oracle Linux [\#77](https://github.com/voxpupuli/puppet-nrpe/pull/77) ([sagepe](https://github.com/sagepe))
- Add Puppet 8 support [\#75](https://github.com/voxpupuli/puppet-nrpe/pull/75) ([bastelfreak](https://github.com/bastelfreak))
- puppetlabs/stdlib: Allow 9.x [\#74](https://github.com/voxpupuli/puppet-nrpe/pull/74) ([bastelfreak](https://github.com/bastelfreak))
- Add the ability to manage the user and group for nrpe [\#39](https://github.com/voxpupuli/puppet-nrpe/pull/39) ([coreone](https://github.com/coreone))

**Fixed bugs:**

- fix\(nrpe\): require all SSL file parameters together [\#124](https://github.com/voxpupuli/puppet-nrpe/pull/124) ([alaunay](https://github.com/alaunay))
- Fix `allow_bash_command_substitution` [\#115](https://github.com/voxpupuli/puppet-nrpe/pull/115) ([bwitt](https://github.com/bwitt))
- Fix Gentoo test coverage [\#107](https://github.com/voxpupuli/puppet-nrpe/pull/107) ([alaunay](https://github.com/alaunay))

**Closed issues:**

- Release of 6.0.1rc1 onto forge [\#85](https://github.com/voxpupuli/puppet-nrpe/issues/85)
- Hiera nrpe::plugins and hiera:commands not working on ubuntu 20.04 and 22.04 [\#67](https://github.com/voxpupuli/puppet-nrpe/issues/67)
- Dependency update [\#66](https://github.com/voxpupuli/puppet-nrpe/issues/66)
- Parameter allowed\_hosts does not accept IP Addresses with subnets \(xyz/subnet\) [\#46](https://github.com/voxpupuli/puppet-nrpe/issues/46)
- server\_address [\#45](https://github.com/voxpupuli/puppet-nrpe/issues/45)
- Required packages vary in different Debian releases [\#35](https://github.com/voxpupuli/puppet-nrpe/issues/35)
- No way of changing nrpe::command file owner or group [\#13](https://github.com/voxpupuli/puppet-nrpe/issues/13)

**Merged pull requests:**

- Fix doc typos and drop stale EL7 README note [\#126](https://github.com/voxpupuli/puppet-nrpe/pull/126) ([bwitt](https://github.com/bwitt))
- docs\(nrpe\): document user management with supplementary\_groups [\#125](https://github.com/voxpupuli/puppet-nrpe/pull/125) ([alaunay](https://github.com/alaunay))
- docs\(nrpe\): fix allowed\_hosts type in SSL example [\#122](https://github.com/voxpupuli/puppet-nrpe/pull/122) ([alaunay](https://github.com/alaunay))
- Remove nonexistent `sudo_command` param docs [\#120](https://github.com/voxpupuli/puppet-nrpe/pull/120) ([bwitt](https://github.com/bwitt))
- Remove reference to  `recurse => true` from example Class\['nrpe'\] definition in README.md [\#51](https://github.com/voxpupuli/puppet-nrpe/pull/51) ([vollmerk](https://github.com/vollmerk))

## [v6.0.0](https://github.com/voxpupuli/puppet-nrpe/tree/v6.0.0) (2023-03-10)

[Full Changelog](https://github.com/voxpupuli/puppet-nrpe/compare/v5.0.0...v6.0.0)

**Breaking changes:**

- Drop EOL Debian 8, Ubuntu 16.04 [\#55](https://github.com/voxpupuli/puppet-nrpe/pull/55) ([smortex](https://github.com/smortex))

**Implemented enhancements:**

- NRPEv3 Support for FreeBSD - Add param listen\_queue\_size [\#64](https://github.com/voxpupuli/puppet-nrpe/pull/64) ([Toutzn](https://github.com/Toutzn))
- Add support for Debian 10, 11 and Ubuntu 18.04, 20.04 [\#56](https://github.com/voxpupuli/puppet-nrpe/pull/56) ([smortex](https://github.com/smortex))

**Closed issues:**

- nrpe Package on 20.04 is Persistently Reinstalling as a Corrective Action [\#65](https://github.com/voxpupuli/puppet-nrpe/issues/65)

**Merged pull requests:**

- docs: fix typo [\#62](https://github.com/voxpupuli/puppet-nrpe/pull/62) ([MindTooth](https://github.com/MindTooth))
- dont hardcode facter versions in tests [\#61](https://github.com/voxpupuli/puppet-nrpe/pull/61) ([bastelfreak](https://github.com/bastelfreak))
- Allow stdlib 8.0.0 [\#53](https://github.com/voxpupuli/puppet-nrpe/pull/53) ([smortex](https://github.com/smortex))

## [v5.0.0](https://github.com/voxpupuli/puppet-nrpe/tree/v5.0.0) (2021-05-06)

[Full Changelog](https://github.com/voxpupuli/puppet-nrpe/compare/v4.0.0...v5.0.0)

**Breaking changes:**

- Add Puppet 7 support; Drop Puppet 5 support; concat/stdlib: Allow 7.x [\#48](https://github.com/voxpupuli/puppet-nrpe/pull/48) ([bastelfreak](https://github.com/bastelfreak))
- Drop EOL EL 5 & 6 [\#44](https://github.com/voxpupuli/puppet-nrpe/pull/44) ([ekohl](https://github.com/ekohl))

**Implemented enhancements:**

- Support IP addresses with subnets in allowed\_hosts [\#47](https://github.com/voxpupuli/puppet-nrpe/pull/47) ([ghost](https://github.com/ghost))
- Add pid directory management [\#38](https://github.com/voxpupuli/puppet-nrpe/pull/38) ([coreone](https://github.com/coreone))

**Fixed bugs:**

- Add amd64 as recognised Gentoo arch [\#40](https://github.com/voxpupuli/puppet-nrpe/pull/40) ([optiz0r](https://github.com/optiz0r))

**Closed issues:**

- Error when package\_name is customized [\#41](https://github.com/voxpupuli/puppet-nrpe/issues/41)

## [v4.0.0](https://github.com/voxpupuli/puppet-nrpe/tree/v4.0.0) (2020-05-10)

[Full Changelog](https://github.com/voxpupuli/puppet-nrpe/compare/v3.0.0...v4.0.0)

**Breaking changes:**

- drop Ubuntu 14.04 support [\#26](https://github.com/voxpupuli/puppet-nrpe/pull/26) ([bastelfreak](https://github.com/bastelfreak))
- modulesync 2.7.0 and drop puppet 4 [\#23](https://github.com/voxpupuli/puppet-nrpe/pull/23) ([bastelfreak](https://github.com/bastelfreak))

**Implemented enhancements:**

- Add `commands` and `plugins` parameters [\#17](https://github.com/voxpupuli/puppet-nrpe/pull/17) ([alexjfisher](https://github.com/alexjfisher))

**Fixed bugs:**

- Allow puppetlabs/concat 6.x, puppetlabs/stdlib 6.x; require at least concat 4.1.0 instead of 3.0.0 [\#24](https://github.com/voxpupuli/puppet-nrpe/pull/24) ([dhoppe](https://github.com/dhoppe))

**Closed issues:**

- Adding interface for Hiera and nrpe resources [\#16](https://github.com/voxpupuli/puppet-nrpe/issues/16)

**Merged pull requests:**

- Use voxpupuli-acceptance [\#33](https://github.com/voxpupuli/puppet-nrpe/pull/33) ([ekohl](https://github.com/ekohl))
- Enable changing allow\_weak\_random\_seed config param [\#29](https://github.com/voxpupuli/puppet-nrpe/pull/29) ([jorhett](https://github.com/jorhett))
- drop RHEL5, add Debian8/ubuntu16 support [\#19](https://github.com/voxpupuli/puppet-nrpe/pull/19) ([bastelfreak](https://github.com/bastelfreak))
- Add more acceptance tests [\#15](https://github.com/voxpupuli/puppet-nrpe/pull/15) ([alexjfisher](https://github.com/alexjfisher))
- Add basic acceptance tests [\#14](https://github.com/voxpupuli/puppet-nrpe/pull/14) ([alexjfisher](https://github.com/alexjfisher))

## [v3.0.0](https://github.com/voxpupuli/puppet-nrpe/tree/v3.0.0) (2018-11-07)

[Full Changelog](https://github.com/voxpupuli/puppet-nrpe/compare/v2.1.1...v3.0.0)

This is the first [VoxPupuli](https://voxpupuli.org) release of [`puppet/nrpe`](https://forge.puppet.com/pupppet/nrpe).  `puppet/nrpe` is a fork of [`pdxcat/nrpe`](https://forge.puppet.com/pdxcat/nrpe).

Users migrating from `pdxcat/nrpe` should carefully review any breaking changes that may affect them.


**Breaking changes:**

- Use modern facts and stdlib `fact()` function [\#10](https://github.com/voxpupuli/puppet-nrpe/pull/10) ([alexjfisher](https://github.com/alexjfisher))
- Add reference docs and remove redundant `recurse` parameter [\#9](https://github.com/voxpupuli/puppet-nrpe/pull/9) ([alexjfisher](https://github.com/alexjfisher))
- Convert to EPP templates and add Puppet 4+ data types to parameters [\#6](https://github.com/voxpupuli/puppet-nrpe/pull/6) ([alexjfisher](https://github.com/alexjfisher))

**Implemented enhancements:**

- Add `supplementary_groups` parameter [\#7](https://github.com/voxpupuli/puppet-nrpe/pull/7) ([alexjfisher](https://github.com/alexjfisher))
- Parameterize `nrpe::command` file mode [\#5](https://github.com/voxpupuli/puppet-nrpe/pull/5) ([alexjfisher](https://github.com/alexjfisher))

**Merged pull requests:**

- Major refactor into install/config/service pattern [\#8](https://github.com/voxpupuli/puppet-nrpe/pull/8) ([alexjfisher](https://github.com/alexjfisher))
- Fixup metadata.json, add travis secret for VP fork [\#4](https://github.com/voxpupuli/puppet-nrpe/pull/4) ([alexjfisher](https://github.com/alexjfisher))
- Use full apache 2 license text [\#3](https://github.com/voxpupuli/puppet-nrpe/pull/3) ([alexjfisher](https://github.com/alexjfisher))
- Update README [\#2](https://github.com/voxpupuli/puppet-nrpe/pull/2) ([alexjfisher](https://github.com/alexjfisher))

## v2.1.1 (2016-06-09)

* Fix file perms

## v2.1.0 (2016-06-07)

* Take the parameters given to the module into account, rather than the defaults from the params.pp when creating commands.
* Fix `nrpe::include_dir` bug
* make management of nrpe package optional
* Use variable for title of service resource to be consistent
* Allow other users than root to be sudoed

## v2.0.0 (2015-06-16)

* Add Gentoo support.
* Re-add inherit params.
* Allow hiera-based override of nrpe user/group/pid.
* Fix variable naming.
* 1ca413e Add all other NRPE config parameters: `allow_bash_command_substitution`, `log_facility`, `server_port`, `command_prefix`, debug, `connection_timeout`; also add `dont_blame_nrpe` to `nrpe::params`.
* Add support for SLES
* Added support to set file mode of plugin file
* Added support for the 'content' attribute for a plugin
* Added sudo support
* Add support for OpenBSD.
* Make `command_timeout` configurable.
* Allow to specify fully qualified commands.
* Specify `server_address` in nrpe class.
* change package name from nrpe2 to nrpe for freebsd
* add 32bit architecture for RedHat OS family
* removed `dont_blame_nrpe` from params
* Fixed typo, missing bracket after list in params.pp near line 78
* corrected syntax
* added `dont_blame_nrpe`
* corrected FreeBSD package names
* added SUSE default params
* cfg template w/ @libdir fact

## (v1.0.0) (2014-02-26)

### Summary:

This release adds FreeBSD osfamily support and support
for adding nrpe plugins.

### Features:

* Add FreeBSD support
* Add plugin command

### Bugfixes:

* OpenCSW changed the paths of configs files

## v0.0.4 (2013-10-20)

### Summary:

This is a bug fix release

### Bug fixes:

* Fix puppet 3.x bug with array namevars
* Puppet lint fixes

## v0.0.3 (2013/09/25)

* Add Rakefile, Gemfile and update .gitignore
* Merge pull request #1 from ripienaar/puppet\_3\_2\_1\_deprecations
* Puppet 3.2.1 has deprecated 'foo' as a means of accessing variables in templates instead now requiring '@foo' and will log warnings about this.

## v0.0.2 (2013/02/02)

* Bump version to 0.0.2 for forge release
* Remove nrpe plugin.
* Fix spelling of the word command in README
* Ignore pkg directory
* Add ability to purge nrpe::commands
* Add smoke tests
* Add dependencies to the README
* Fix typo with `nagios_plugin` package for solaris
* Add nagios-plugin package param
* Add `nrpe::command` functionality
* Add redhat params to nrpe
* Change `allowed_hosts` from a string to an array
* Initial commit for nrpe module


\* *This Changelog was automatically generated by [github_changelog_generator](https://github.com/github-changelog-generator/github-changelog-generator)*
