# random-string-secure

Generate cryptographically random strings from an alphabet you choose — for API tokens, temporary passwords, and nonces.

```java
import io.github.morimelon.randomstringsecure.RandomStringSecure;

String token = RandomStringSecure.generate(32, "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789");
```

## Install

Maven coordinates: `io.github.morimelon:random-string-secure:2.0.0`. Requires Java 17 or newer; no runtime dependencies.

The package is published to GitHub Packages. Add the repository and dependency to `pom.xml`:

```xml
<repositories>
  <repository>
    <id>github-morimelon</id>
    <url>https://maven.pkg.github.com/morimelon/minimori-packages</url>
  </repository>
</repositories>

<dependencies>
  <dependency>
    <groupId>io.github.morimelon</groupId>
    <artifactId>random-string-secure</artifactId>
    <version>2.0.0</version>
  </dependency>
</dependencies>
```

GitHub Packages requires authentication, even for public packages. Put a token with the `read:packages` scope in `~/.m2/settings.xml` under the same `id`:

```xml
<settings>
  <servers>
    <server>
      <id>github-morimelon</id>
      <username>YOUR_GITHUB_USERNAME</username>
      <password>${env.GITHUB_TOKEN}</password>
    </server>
  </servers>
</settings>
```

For Gradle, add `maven("https://maven.pkg.github.com/morimelon/minimori-packages")` with the same credentials, then `implementation("io.github.morimelon:random-string-secure:2.0.0")`.

## Usage

```java
String hex = RandomStringSecure.generate(32, "0123456789abcdef");                  // 128 bits
String pin = RandomStringSecure.generate(6, "0123456789");                         // about 20 bits
String friendly = RandomStringSecure.generate(10, "abcdefghjkmnpqrstuvwxyz23456789"); // no look-alikes
```

To reach a target strength, use length ≥ bits ÷ log₂(alphabet size). For 128 bits: 32 hex characters, or 22 characters from a 62-character alphanumeric alphabet.

## API

### `static String RandomStringSecure.generate(int length, String alphabet)`

| Parameter | Description |
| --- | --- |
| `length` | Number of characters in the result, 1 through 1024. |
| `alphabet` | Characters to choose from. Needs at least two distinct characters. |

Returns a string of `length` characters, each chosen independently and uniformly from the alphabet with `SecureRandom.nextInt`, which has no modulo bias.

- The alphabet is read as Unicode code points, so emoji and other characters outside the Basic Multilingual Plane work, and "length" means code points.
- Duplicate characters in the alphabet are removed first, so `"aab"` behaves like `"ab"` and every distinct character has the same probability.

Throws `IllegalArgumentException` when `length` is outside 1 through 1024, or `alphabet` is `null` or has fewer than two distinct characters.

The class is thread-safe.

## Changes in 2.0.0

- **Breaking:** the groupId and Java package are now `io.github.morimelon` (previously `io.github.xmori`), and the package is published from `https://maven.pkg.github.com/morimelon/minimori-packages`. Update your dependency coordinates, repository URL and imports. The API is unchanged.

## License

MIT
