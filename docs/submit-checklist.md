# Community Template Gallery release checklist

Use the folder containing `template.tpl` as the repository root. The initial metadata placeholder is intentional. Never submit it.

1. **Publish the guides.** Publish the [English draft](en-gtm-arabic-normalizer.md) at [the English documentation URL](https://ahmed-abdelhamed.com/en/gtm-arabic-normalizer/). Optionally publish the [Arabic draft](ar-gtm-arabic-normalizer.md) at [the Arabic guide URL](https://ahmed-abdelhamed.com/gtm-arabic-normalizer/). Confirm each published page returns HTTP 200 while signed out. Check the examples, language direction and rendered JSON-LD.
2. **Import.** Open a live GTM Web container → Templates → Variable Templates → New → ⋮ → Import. Select `template.tpl`.
3. **Validate and export.** In Info, confirm the name, description and icon preview. Review the terms and check **Agree to the Community Template Gallery Terms of Service**. Check all four modes and conditional fields in the preview. Permissions must be empty. In Tests, run every scenario and require all to pass. Click Save, then ⋮ → Export and overwrite `template.tpl`. Check that the export retained the terms, thumbnail and zero permissions. Restore `"categories": ["UTILITY", "CONVERSIONS", "ANALYTICS"]` in INFO if the editor removed it. Run `node scripts/verify-local.js` again. Resolve any differences before committing. Use GTM Preview with synthetic inputs for all four modes.
4. **Create the repository.** As `elalmy`, create the empty public [gtm-mena-arabic-normalizer repository](https://github.com/elalmy/gtm-mena-arabic-normalizer). Skip generated files. Keep Issues enabled and confirm email notifications for issues are on. Use `main` as the default branch.
5. **Commit 1 contains the validated template.** From this folder, run the following for the new repository. Copy the full 40-character SHA printed by the last command.

   ```powershell
   git init -b main
   git remote add origin https://github.com/elalmy/gtm-mena-arabic-normalizer.git
   git add template.tpl LICENSE README.md icon.png .gitignore docs scripts
   git commit -m "Release MENA & Arabic Data Normalizer"
   git push -u origin main
   git rev-parse HEAD
   ```

6. **Commit 2 records Commit 1.** Replace `REPLACE_WITH_FULL_40_CHAR_COMMIT_SHA_OF_TEMPLATE_TPL` in `metadata.yaml` with that SHA in quotes under `versions[0].sha`. The two checks below must succeed before committing. Confirm the public root has only one template.

   ```powershell
   git diff --exit-code HEAD -- template.tpl
   node scripts/verify-local.js
   git add metadata.yaml
   git commit -m "Point Gallery metadata to initial template release"
   git push origin main
   git rev-parse HEAD~1
   ```

   The last output must equal the metadata SHA. If the template changes after Commit 1, commit the changed template first and use its new SHA.

7. **Submit.** Sign in to GitHub as `elalmy`. Open the [Community Template Gallery](https://tagmanager.google.com/gallery) → ⋮ → Submit Template. Authorize access if prompted and submit `https://github.com/elalmy/gtm-mena-arabic-normalizer`. Check the [submission requirements](https://developers.google.com/tag-platform/tag-manager/templates/gallery) before sending.
8. **Monitor review.** Allow roughly two weeks to several months for planning. This is an estimate with no guaranteed SLA. An approval email may never arrive. Check the Gallery periodically and monitor GitHub Issues. Once public, share the [manual template download](https://raw.githubusercontent.com/elalmy/gtm-mena-arabic-normalizer/main/template.tpl) immediately with the import instructions.
9. **Future releases.** Repeat the editor checks and export. Verify, commit and push the updated template and related files first. Copy the new full SHA with `git rev-parse HEAD`. Prepend a new entry under `versions` with that SHA and concise change notes. Preserve older entries. Verify, commit metadata separately and push to `main`. Every changed re-export requires a fresh template commit and matching metadata SHA.
