# Maskotto Homebrew tap

Install the Maskotto workspace setup client on macOS:

```sh
brew install bidrock/tap/maskotto
maskotto setup claude-desktop
```

Update an existing installation with `brew update && brew upgrade maskotto`.

If the tap is already configured, `brew install maskotto` works. Follow Homebrew's trust prompt if one appears. On a managed Mac, ask your administrator to provision the tap.

The wizard opens https://maskotto.bidrock.io for workspace approval, then Claude's own subscription sign-in. It writes a private Desktop gateway profile and prints the import instructions. Never share the profile, subscription token, or installation key. New installation keys expire after 365 days and can be revoked sooner.
