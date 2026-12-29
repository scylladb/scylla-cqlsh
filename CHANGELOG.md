## v6.1.5-scylla

* ci: make the qa-admin team the code owner (c97a14b)
* ci: create the release commit through the API, so it is signed (496cf23)
* ci: add CODEOWNERS for .github (cd30325)
* ci: don't keep the checkout credentials (ef648c4)
* ci: upload packages to S3 through an AWS role, no stored keys (153d36c)
* ci: pass the tag names to the changelog step through env (887b105)
* ci: publish to PyPI only through the protected pypi environment (e0be8bc)
* chore(deps): update scylladb/scylla docker tag to v2026.4.2 (78e77e8)
* chore(deps): update scylladb/github-automation digest to fb443b9 (a9f67d3)
* ci: drop the Docker Hub description workflow (ff907c3)
* chore(deps): update aws-actions/configure-aws-credentials action to v6.3.3 (1affb80)
* ci: update the Docker Hub description with the OIDC login (7351527)

## v6.1.4-scylla

* ci: use OIDC for Docker Hub login and PyPI publishing (a064111)
* ci: upload the packages with the org S3 keys (51c0069)

## v6.1.3-scylla

* cqlsh: import the driver from our own lib/site-packages first (e56c174)

## v6.1.2-scylla

* chore(deps): update aws-actions/configure-aws-credentials action to v6.3.2 (4e47f75)
* chore(deps): update scylladb/github-automation digest to 8e9b24c (3f4d564)
* chore(deps): update softprops/action-gh-release action to v3.0.6 (d2ae133)
* chore(deps): update scylladb/scylla docker tag to v2026.4.1 (2ff73b9)
* chore(deps): update dependency scylla-driver to v3.29.14 (8148c36)
* chore(deps): update scylladb/github-automation digest to 7fcfb39 (220110e)
* packaging: release rpm/deb packages on their own (e311a51)
* ci: upload only the wheel and sdist to PyPI (f12a0f4)
* chore(deps): update scylladb/scylla docker tag to v2026.4.0 (2354696)
* chore(deps): update softprops/action-gh-release action to v3.0.5 (32a5d24)
* chore(deps): update astral-sh/setup-uv action to v10.4.2 (36c38c8)
* chore(deps): update actions/create-github-app-token action to v3.4.0 (4b3f32d)
* chore(deps): update scylladb/github-automation digest to 7ff70cb (7fd1ea1)
* ci: cancel a superseded PR run of build-push.yml [QATOOLS-530] (dc0869f)

## v6.1.1-scylla

* cqlsh: add --safe-mode confirmation for DROP/TRUNCATE (ade2fbb)
* ci: automate releases with a rolling release PR (af88f59)
* chore(deps): update softprops/action-gh-release action to v3.0.4 (23a37a1)
* chore(deps): update scylladb/github-automation digest to 575136a (a48a2df)
* chore(deps): update docker/login-action action to v4.8.0 (7bfeb73)
* ci: run the Windows and macOS jobs on PRs only when labeled (c669bb4)
* cqlsh: complete the indexed column, not the raw index target (2ce6368)
* pylexotron: raise on a bad grammar literal instead of printing (ddaa01b)
* authproviderhandling: accept duck-typed auth providers (456bfbc)
* copyutil: remove dead strace helper (160d1a8)
* fix: ensure file handle is closed in do_source using try/finally (3389968)
* fix: use context manager for file handle in get_file_encoding_bomsize (4259444)
* security: validate auth provider is a subclass of AuthProvider (4252bd5)
* security: replace eval() with ast.literal_eval() in pylexotron.py (d5f5135)
* security: remove shell=True from subprocess.call in do_clear (c3bcd20)
* security: replace os.system() with subprocess.Popen() in copyutil.py (756e57c)

