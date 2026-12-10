# runcontainers

Images that bob's runbox runs code in: `ghcr.io/zetaoss/runcontainers/<lang>:v<VERSION>` (`latex` also as `tex`).

## Layout

Each image is a directory `img/<lang>/` and its build context:

- `Dockerfile`: the image. Its base image has a version tag in `FROM` (no build args), so a local `docker build`
  gives the same image as CI.
- `test.Dockerfile`: built `FROM` the new image (`--build-arg IMAGE=...`); a failing `RUN` fails the build. It runs
  a small program with the command, working directory and user bob uses for the language
  (`internal/runbox/lang.go` in bob), so an update that breaks how bob runs code fails here first. Every image has
  one; pull requests fail without it.
- The libraries a program can use, pinned in the language's own manifest: `java/build.gradle`,
  `kotlin/build.gradle` (the `kotlin-stdlib` version picks the `kotlinc` release), `php/composer.json` and
  `composer.lock`, `python/requirements.txt`, `go/go.mod` and `go.sum` (`tools.go` lists the modules).
  Notebook images (`mamba`), `latex` (`tlmgr`) and Debian packages install the current versions of their base.

Keep every version in one of these files only, so an update needs no other edit: `python` selects its matplotlib
backend with `MPLBACKEND` instead of patching `site-packages/python3.x`, `php` runs Composer on the runtime PHP
instead of setting `platform.php`, and `r-notebook` pins `r-base` to the image's own R version (read with `R`).

To check an image locally:

```sh
docker build -t rc-test/ruby img/ruby && docker build -f img/ruby/test.Dockerfile --build-arg IMAGE=rc-test/ruby img/ruby
```

## Updates

Dependabot opens one pull request on the 1st of every month that updates every pinned version (`FROM` tags and the manifests
above; `.github/dependabot.yml`). Pull requests build and test the images they change (every image when `.github/`
changes), and a Dependabot pull request merges itself when they all pass. A failing one stays open: fix it on its
branch or in another pull request. Build jobs time out after 30 minutes.

Some updates are held back in `dependabot.yml`: odd Perl minor versions (development releases) and MySQL past the
9.7 LTS line. `texlive/texlive:latest-small` has no versioned small tag and follows the current TeX Live.

## Release

`VERSION` holds the repository version (`0.x.y`, semver), and every image is published at it.

- On the 3rd of every month `monthly-release` releases the next patch version when images changed since the last
  release.
- Bump `VERSION` in a pull request for a minor release (a change users see: language or base major/minor version,
  packages or data added or removed, a new language; breaking changes are minor while in 0.x) or to release in
  between. Merging it runs the `release` workflow.

`release` builds and tests the images changed since the previous release and pushes them with build provenance
(`gh attestation verify oci://<image> -R zetaoss/runcontainers`). Unchanged images get the new version tag on the
same digest (no rebuild), so every release has all images. When the release succeeds, `latest` of every image moves
to it. Version tags are never deleted. Put `[rebuild]` in the pull request title to rebuild every image. Rerun
failed jobs to retry a release.

bob keeps the runcontainers version (`runcontainersVersion` in bob); set it there and release bob to use new
images.
