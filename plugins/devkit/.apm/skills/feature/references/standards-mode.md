# Standards mode

Use this mode for a request to bring an area to the standards, or to apply a review's standards findings.

- An **element** is one kind of deviation with every place it occurs, and two kinds with the same fix are one element.
- An element is **cheap** if each place takes about ten lines or fewer, the edit is the same everywhere and it uses a value the repository already declares.
- An element is **costly** if the edit is long, differs from place to place, or changes a dependency, a lockfile, a public name or a public contract.
- Count as a deviation only what the official docs call a "must" or "deprecated".
- Make at most two docs lookups per technology, and send only the technology, its version and the topic.
- Read the area the user named in step 2, the whole repository on request, or the review's files.
- List each element in step 3 with its rule, its cost and its number of places, and wait for the user's approval of a list that touches more than ten files.
- Apply the cheap elements to the whole area in step 5, so that every file matches its siblings, and write no test.
- Keep every baseline check passing in step 5, and undo by hand an element that breaks one, then list it as costly.
- List under `Non-standard elements` in step 7 the costly elements, the generated files you left out and the technologies you didn't check.
