# Persistent Unity 6.3 LTS Android environment

This branch prepares a GitHub Codespace configuration. Unlike a GitHub Actions runner, a Codespace keeps its workspace files when it is stopped and resumed. It is still a cloud environment, not a permanently running VM: it can be stopped, deleted, or removed after its retention period.

## Important: check the free quota before creating it

GitHub's current personal Free allowance is 15 GB-month of Codespaces storage and 120 compute hours per month. The previous Unity installation increased runner disk use by about 18 GB (from 60 GB to 78 GB). The compact Android module selection below avoids installing three extra Android SDK platform versions, but its final size has not yet been measured in a Codespace.

**Do not enable paid usage or add a payment method just for this setup without a parent/guardian reviewing the cost settings.** If the free quota is exhausted and there is no payment method, GitHub blocks further Codespaces use rather than continuing for free. See:
- https://docs.github.com/en/billing/concepts/product-billing/github-codespaces
- https://docs.github.com/en/codespaces/about-codespaces/understanding-the-codespace-lifecycle

## Create the persistent environment

1. Open this repository on GitHub and switch to branch `unity-codespaces-persistent`.
2. Open the repository's **Code** menu, choose **Codespaces**, then create a Codespace on this branch.
3. Select the 2-core / 8 GB / 32 GB machine if GitHub offers the configured option.
4. Wait for the post-create step to install the lightweight Unity CLI. The Codespace then runs the automatic setup helper. It cannot sign in or accept legal terms on your behalf.

## Sign in and install

Open the Codespaces terminal.

1. The only unavoidable terminal step is `unity auth login`. Complete sign-in on the official Unity page. Do not share passwords, one-time codes, or tokens.
2. The Unity account holder must personally activate/review the Personal license if Unity requires it: `unity license activate --personal`. Read and accept any displayed official terms only after reviewing them.
3. Reopen/restart the Codespace. The configured `postStartCommand` will detect the signed-in account and automatically install Unity Editor 6000.3.30f1 and Android Build Support. It skips installation if its success marker and Editor are already present.

The automatic installer selects the Android Build Support, SDK/NDK tools and OpenJDK modules. If Unity CLI requests additional legal consent or interactive confirmation, the setup stops rather than accepting terms automatically.

## Verify and use

```bash
unity editors --installed --long
unity license status
```

The Editor binary is expected at:

```
~/Unity/Hub/Editor/6000.3.30f1/Editor/Unity
```

This is a terminal-first environment intended for automated/headless Android builds. It does not provide a normal desktop Unity Editor window inside the browser. Unity projects should be committed to a Git branch regularly; the Codespace disk is persistent across stop/resume, but it is not a backup.

## Stop safely

Use **Codespaces: Stop** when finished. Do not delete the Codespace if you want to keep its installed Editor and project files. Stopped Codespaces still consume storage quota while they exist. GitHub documents the default inactivity deletion period and storage billing in the links above.
