const String jewelryContent = r'''
# Jewelry - Golden Integration Tests

It has been quite some while since I last wrote a blog post, but here we are again! I promise to share with you whenever I try or build something that really excites me and that I think other developers can actually use; so it's my Show and Tell today! :)

In a fast-changing world where Artificial Intelligence completely overhauls the way we think about developing software, we also need to think of different tooling. Because a craftsman is only as good as its tools are. The tool I built has its origin story a couple of years ago. When I started developing Flutter apps, I loved building for the platform. Visually it looked the same on all different kinds of phones and operating systems, and that was very powerful. Later when visiting a Flutter Meetup by FlutterNL, I got inspired by René Floor, who taught me the amazing world of Golden Tests. It immediately changed the way I was thinking about testing! This method of making screenshots of your app and comparing them to previously made master images was mind-boggling to me. As someone with a pragmatic approach to development, these kinds of visual tests were super nice. You see results instantly and maintaining them is way simpler than any other UI test. You’re already understanding, I completely fell in love! Over the next years I wouldn’t leave without my golden test suite in my back pocket, and introduced it in every Flutter company I started at.

Writing unit tests this way was and is super helpful. But what about integration testing? In a world where complete features can be written so much faster than before, it would be nice to more easily test those as well, especially if that can be visual. I’ve recently built a tool for golden testing animations ([check it out here](https://pub.dev/packages/flutter_golden_animation)) and my mind went in an extension of that. What if we could test whole features?

This is where I thought of Jewelry. (What do you do with loads of gold? Make jewelry of course!) I wanted to capture every frame of an integration test and compare this to a set of golden frames. This so you only have to run through the scenario and not have to check if every element is on screen; writing a lot of asserts isn’t needed in our case! (But you can still write specific asserts if you want.)

![A Jewelry scenario from my Pamigo app: the test code next to the recorded frames, step by step](assets/assets/blogpost/jewelry/pamigo-match.gif)

The strength here is that you record a session, but you have a ‘fluid’ timing window in which certain actions happen. So even if you have a lagging emulator for your test and it takes longer, that doesn’t matter. As long as it eventually starts the next ‘phase’ just like your golden tests, it works. It matches up all test phases and asserts those.

![How Jewelry works: record the golden frames, run the test again, match the steps and compare the frames](assets/assets/blogpost/jewelry/how-it-works.png)

While building and testing this I also struggled with animations or certain areas in the screen that were inconsistent. This is where I implemented a feature that can mark those dead areas for certain steps in the test. This way, your tests just don’t look at that small spinner that may be inconsistent to test, or a field that changes based on things you can’t control easily in testing.

Failing tests are nice, but just seeing a red line isn’t helpful. That is why Jewelry also comes with a dashboard where you can scrub through the actual and goldens together and easily see where the diff in your video happens. This makes fixing your mistake or accepting new goldens easy!

![A failing run: an extra button was added to the home screen, shown next to the golden with the diff highlighted](assets/assets/blogpost/jewelry/pamigo-failure.gif)

You can imagine that running a lot of integration tests and videotaping them is a pain, so the package also comes with a feature to run more emulators in parallel. This way you can slice your testing time in 4 or even 5 if you have a big boy MacBook. I wouldn’t recommend running these tests on CI as it takes a lot of compute and time. But see this as a kind of acceptance testing phase you can do before you ship a large feature or move from develop to staging.

I don’t want to hold you any longer, as I advise you to just try it out if you like the concept! Tests should be easy to write and fast to see some progress.

Jewelry is out on pub.dev in a beta stage, but it's already working for my own projects. Check it out on pub.dev: [pub.dev/packages/jewelry](https://pub.dev/packages/jewelry)

If you have any questions or feedback, feel free to send me a message or submit an issue over at GitHub! Love to hear what you’re thinking about the project.

Thanks for reading all the way to the bottom, and hope to see you some time soon <3
''';
