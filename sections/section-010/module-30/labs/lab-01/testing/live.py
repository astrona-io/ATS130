# The lab's own checks. check.py runs this file with wants(), git(),
# exists() and read() defined.


def answer(name):
    """The text of one answer file in the workspace, without surrounding space."""
    path = WORKSPACE + '/' + name
    assert exists(path), 'Missing ' + path
    return read(path).strip()


if wants('oneline-flag'):
    assert answer('oneline-flag.txt') == '--oneline', 'oneline-flag.txt does not name the one-line option'

if wants('history-list'):
    require_repository()
    assert answer('history.txt') == git('log', '--oneline'), 'history.txt does not match git log --oneline'

if wants('recent-list'):
    require_repository()
    assert answer('recent.txt') == git('log', '--oneline', '-2'), 'recent.txt does not hold exactly the two newest commits, one line each'
