# Configures the ShiftLeader2 repositories.
class shiftleader::apt (
  Enum['present','absent'] $ensure = 'present',
) {
  include ::apt
  include ::shiftleader::deps

  $release = $::facts['os']['distro']['codename'] ? {
    'focal'    => 'jammy',
    'noble'    => 'jammy',
    'resolute' => 'jammy',
    default    => $::facts['os']['distro']['codename'],
  }

  apt::source { 'ShiftLeader2':
    ensure   => $ensure,
    location => 'https://repo.it.ntnu.no/shiftleader2',
    release  => $release,
    repos    => 'main',
    key      => {
      'name'   => 'Shiftleader2.gpg',
      'source' => 'https://repo.it.ntnu.no/shiftleader2/SHIFTLEADER2-GPG-KEY'
    },
    tag      => 'shiftleader-repo',
  }
}

