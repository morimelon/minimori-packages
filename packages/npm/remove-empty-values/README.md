# @morimelon/remove-empty-values

Copy an object without its `null` and `undefined` values (and optionally empty strings) — for cleaning query parameters, form data, or API payloads.

```js
import { removeEmptyValues } from '@morimelon/remove-empty-values';

removeEmptyValues({ name: 'Ada', email: null, phone: undefined, age: 0 });
// { name: 'Ada', age: 0 }
```

## Install

This package is published to GitHub Packages. Add the `@morimelon` scope to your project's `.npmrc` once:

```ini
@morimelon:registry=https://npm.pkg.github.com
//npm.pkg.github.com/:_authToken=${GITHUB_TOKEN}
```

The token needs the `read:packages` scope. Then install:

```sh
npm install @morimelon/remove-empty-values
```

Requires Node.js 20 or newer. The package is an ES module with TypeScript types and no runtime dependencies.

## Usage

```js
// Build a query string from optional filters.
const params = removeEmptyValues({ q: form.q, page: form.page, sort: form.sort }, { emptyStrings: true });
const url = `/search?${new URLSearchParams(params)}`;
```

## API

### `removeEmptyValues(object, options?)`

| Parameter | Type | Description |
| --- | --- | --- |
| `object` | `object` | Non-array object to filter. It is not modified. |
| `options.emptyStrings` | `boolean` | Also remove `''`. Default `false`. |

Returns a new plain object typed as `Partial<T>`.

Throws `TypeError` when `object` is `null`, an array, or not an object.

## Behavior

| Value | Removed? |
| --- | --- |
| `null`, `undefined` | always |
| `''` | only with `emptyStrings: true` |
| `0`, `false`, `NaN`, `' '` | never |
| `[]`, `{}` | never |

- Only the top level is filtered. Nested objects and arrays are kept as they are and shared with the input.
- Only own enumerable string keys are copied.

## Changes in 2.0.0

- **Breaking:** the package is now published as `@morimelon/remove-empty-values` (previously `@x-mori/remove-empty-values`). Install the new name and update your imports. The API is unchanged.

## License

MIT
