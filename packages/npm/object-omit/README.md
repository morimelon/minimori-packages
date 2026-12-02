# @morimelon/object-omit

Copy an object without some of its keys — for stripping passwords, internal fields, or database IDs before sending data to a client or a log.

```js
import { objectOmit } from '@morimelon/object-omit';

const user = { id: 7, name: 'Ada', passwordHash: '…' };
objectOmit(user, ['passwordHash']); // { id: 7, name: 'Ada' }
```

The opposite of [`@morimelon/object-pick`](https://github.com/morimelon/minimori-packages/tree/main/packages/npm/object-pick).

## Install

This package is published to GitHub Packages. Add the `@morimelon` scope to your project's `.npmrc` once:

```ini
@morimelon:registry=https://npm.pkg.github.com
//npm.pkg.github.com/:_authToken=${GITHUB_TOKEN}
```

The token needs the `read:packages` scope. Then install:

```sh
npm install @morimelon/object-omit
```

Requires Node.js 20 or newer. The package is an ES module with TypeScript types and no runtime dependencies.

## API

### `objectOmit(object, keys)`

| Parameter | Type | Description |
| --- | --- | --- |
| `object` | `object` | Source object. It is not modified. |
| `keys` | `readonly (keyof T)[]` | Keys to leave out. Keys that are not present are ignored. |

Returns a new object typed as `Omit<T, K>`.

Throws `TypeError` when `object` is `null` or not an object, or `keys` is not an array.

## Behavior

- Own enumerable string **and** symbol keys are copied; inherited and non-enumerable properties are not.
- The copy is shallow: nested objects are shared with the source.
- The result has a null prototype, so an own `__proto__` key (for example from `JSON.parse`) stays an ordinary property. Spread the result (`{ ...rest }`) if you need a normal object, for example before calling `hasOwnProperty` on it.

## Changes in 2.0.0

- **Breaking:** the package is now published as `@morimelon/object-omit` (previously `@x-mori/object-omit`). Install the new name and update your imports. The API is unchanged.

## License

MIT
