# PHP / Laravel / WordPress

## Detection (PHP.1)
`composer.json` marks the stack. Laravel: `artisan` file present. WordPress: `wp-content/` or plugin/theme headers.

## Verify-command resolution (PHP.2)
Resolve in this order; never `composer install` new tooling to fill a gap — report the gap (G4).

| Gate | 1st choice | Fallback |
|---|---|---|
| static analysis | `composer run -s analyse` if the script exists | `vendor/bin/phpstan analyse --no-progress` if present |
| lint/style | `composer run -s lint` if the script exists | `vendor/bin/pint --test` if present, else `php -l <changed files>` (syntax only) |
| test | `composer run -s test` if the script exists | `vendor/bin/phpunit` if present, else `php artisan test` on Laravel |

`php -l` is a syntax check, not a real gate: IF it is the only tool available THEN state that verification is partial (R3.4 still applies to what ran).

## Pitfalls that mark junior/lazy output (PHP.3)
- **PHP.3.1** No error suppression `@`. Handle or propagate; suppression hides the defect from the next reader.
- **PHP.3.2** Strict comparisons: `===`/`!==`. `==` on mixed types is a bug generator (`"0" == false`).
- **PHP.3.3** `declare(strict_types=1);` in new files when the project already uses it (check first, R2.4).
- **PHP.3.4** Database: prepared statements always; string-interpolated SQL is an automatic fail, even in "internal" scripts.
- **PHP.3.5** `??` and `?->` must not paper over states that should be errors: IF null is impossible by contract THEN fail loudly instead of coalescing.
- **PHP.3.6** Laravel: follow the project's existing pattern (Form Requests vs inline validation, Eloquent vs query builder); do not introduce a second pattern.
- **PHP.3.7** WordPress: escape output (`esc_html`, `esc_attr`, `esc_url`), sanitize input, nonces on state-changing actions.

## Gate specifics (PHP.4)
`scripts/gate.sh` handles the table above automatically when the binaries exist in `vendor/bin/`.

## Official documentation (PHP.5)
Consult BEFORE writing any call not verified in this session (R1.4); match the project's PHP/framework version (`composer.json` constraints).
- PHP manual: https://www.php.net/manual
- Laravel: https://laravel.com/docs
- WordPress: https://developer.wordpress.org
- PHPUnit: https://docs.phpunit.de
- PHPStan: https://phpstan.org/user-guide/getting-started
