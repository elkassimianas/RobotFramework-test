# Browser testing with Robot Framework

This smoke test opens headless Chrome, signs in to a test account, waits for the Dashboard text and takes a screenshot. The filename still refers to Activités. The test currently covers login only.

The GitHub Actions workflow runs on pushes to main. Without test credentials the scenario is skipped. A green workflow can therefore mean the browser test was skipped. Check the test count in the report.

## How the test is organized

- [Test case](robotframework-tests/tests/activit%C3%A9s_section.robot) — the steps in the Activités scenario.
- [Keywords](robotframework-tests/resources/keywords.robot) — reusable browser actions.
- [GitHub Actions workflow](.github/workflows/robotFramework.yml) — Python and browser setup, test execution and report collection.

## Local setup

Use Python 3.11, Chrome and a compatible ChromeDriver. From the repository root on Linux or macOS, install the versions used by the workflow.

```bash
python3.11 -m venv .venv
source .venv/bin/activate
python -m pip install robotframework==6.0.2 robotframework-seleniumlibrary==6.2.0
```


Check the suite structure without opening a browser.

```bash
robot --dryrun --outputdir .local-results robotframework-tests/tests/activités_section.robot
```

Set TEST_URL, TEST_EMAIL and TEST_PASSWORD in your local environment using an authorized test account. Keep credentials out of Git. The [variable resource](robotframework-tests/resources/variables.robot) reads these values at runtime.

Run the browser test and check that one test passed with zero skipped.

```bash
robot --outputdir .local-results robotframework-tests/tests/activités_section.robot
```

## Reading results

Open `.local-results/report.html` for the overall result and `.local-results/log.html` to inspect individual steps. Robot Framework also writes `output.xml` for other tools. Check logs and screenshots for sensitive data before sharing them.
