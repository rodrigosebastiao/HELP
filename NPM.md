# NPM UNINSTALL

npm un package

## OR

npm rm package

## Build Clean
npm run build -- --clean

## Rebuild specific or all packages
npm rebuild

## Search a type or package
grep -r "DocumentID\|export.*Data" node_modules/@strapi/*/dist --include="*.d.ts" -l

## List all installed @strapi/* and its versions
npm list | grep @strapi

## Clean cache
npm cache clean --force