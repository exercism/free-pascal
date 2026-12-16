# Instructions append

## Birthdates in Free Pascal

A birthdate is a [`TDateTime`][tdatetime] value, as returned by [`EncodeDate`][encodedate].

`RandomBirthdates` returns the requested number of random birthdates.
Each birthdate should be independently chosen from January 1, 1901 to December 31, 2099, excluding leap years, with each date equally likely.

`EstimatedProbabilityOfSharedBirthday` returns a percentage, from 0 to 100.

## Randomness in Free Pascal

Use the [`Random`][random] function as your source of random numbers.

## Checking randomness

The distribution of random birthdates is checked with [chi-squared tests][chi-squared-test].

[tdatetime]: https://www.freepascal.org/docs-html/rtl/system/tdatetime.html
[encodedate]: https://www.freepascal.org/docs-html/rtl/sysutils/encodedate.html
[random]: https://www.freepascal.org/docs-html/rtl/system/random.html
[chi-squared-test]: https://en.wikipedia.org/wiki/Pearson%27s_chi-squared_test
