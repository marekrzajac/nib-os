# nib Cast hotfix: module scripts

The scripts of the optional nib Cast hotfix Magisk module. The module zip (in Releases) also holds
microG Services and Companion built from microG v0.3.19.252432 with
[pull request 4001](https://github.com/microg/GmsCore/pull/4001), signed with the nib os Cast hotfix key.
How to use it: [docs/cast-hotfix.md](../docs/cast-hotfix.md).

- `customize.sh`: refuses nib os older than 1.2; warns if Play Integrity Fork is on.
- `post-fs-data.sh`: before the module's files are put in place, checks nib os' own microG. If it has Cast
  built in, the module switches itself off; if it's a newer microG without Cast, it warns once.
- `service.sh`: after startup, checks that microG really sees the module's files.
