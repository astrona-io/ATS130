# The lab's own checks. check.py runs this file with wants(), git(),
# commits(), changed_files(), as_student(), exists() and read() defined.
NAME = 'Nova Reyes'
EMAIL = 'nova@starfleet.example'


def global_setting(key):
    """One value from student's global settings, or None when it is not set."""
    result = as_student('git', 'config', '--global', '--get', key, success=False)
    return result.stdout.strip() if result.returncode == 0 else None


if wants('user-identity'):
    assert global_setting('user.name') == NAME, 'The global user.name is not Nova Reyes'
    assert global_setting('user.email') == EMAIL, 'The global user.email is not nova@starfleet.example'

if wants('default-branch'):
    assert global_setting('init.defaultBranch') == 'main', 'The global init.defaultBranch is not main'

if wants('first-commit'):
    require_repository()
    history = commits()
    assert len(history) == 1, 'The repository must hold exactly one commit'
    author = git('log', '-1', '--format=%an <%ae>')
    assert author == NAME + ' <' + EMAIL + '>', 'The commit author is ' + author
    assert changed_files('HEAD') == ['notes.md'], 'The commit must add notes.md'

if wants('settings-list'):
    path = WORKSPACE + '/settings.txt'
    assert exists(path), 'Missing ' + path
    listed = as_student('git', 'config', '--global', '--list').stdout
    assert 'user.name=' + NAME in listed, 'The global settings have no user.name yet'
    assert read(path).strip() == listed.strip(), 'settings.txt does not match git config --global --list'
