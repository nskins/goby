# Contributing

Thank you for your interest in contributing! Contributors of all skill levels are welcome. We do our best to identify issues that are suitable for open-source newcomers and veterans alike. Please see the [Issues](https://github.com/nskins/goby/issues) tab or tackle a completely unknown problem or feature! Also, please feel free to reach out to the owner ([nskins@umich.edu](mailto:nskins@umich.edu)) for any questions, comments, etc.

Please follow these guidelines to ease the process of merging your contribution.

## Code Style

Blank lines should contain no spaces. Use standard functions in Ruby to the best of your knowledge (don't reinvent the wheel). Write [DRY](https://en.wikipedia.org/wiki/Don%27t_repeat_yourself) code. Please make your implementation both readable and succinct.

## Testing

Writing test cases is very important, but not all fixes require tests. For example, a runtime error caused by a typo does not require a regression test. AI agents are particularly notorious for silly tests, so please make sure that your tests are providing value.

Aim to cover as many lines of your implementation as possible. There are examples showing how to [provide input](https://github.com/nskins/goby/blob/master/spec/goby/util_spec.rb) and [expect output](https://github.com/nskins/goby/blob/master/spec/goby/event/event_spec.rb). Organize the tests in the same way as the many existing tests:

```ruby
Rspec.describe Class do

  context "function" do
    it "should do this" do
      ...
    end

    ...

    it "should do that" do
      ...
    end
  end

end
```

## Documentation

Keep the documentation up-to-date. Use the style present throughout the codebase. For functions, write a description, parameters (if any), and the return value (if non-void). Don't write comments that just translate the code to English. Aside from that, use your best judgment.

## Pull Requests

Ensure that all of your code includes the commits from the `master` branch. Run the `bundle exec rspec` command in the top-level directory to verify that all tests are passing. Pull requests should be made with `master` as the base branch.
