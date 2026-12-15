# get-modified-packages

This action lists the ROS packages that changed since the merge base.

## Usage

### Basic

```yaml
jobs:
  get-modified-packages:
    runs-on: ubuntu-latest
    steps:
      - name: Check out repository
        uses: actions/checkout@v4
        with:
          fetch-depth: 0

      - name: Get modified packages
        id: get-modified-packages
        uses: autowarefoundation/autoware-github-actions/get-modified-packages@v1
```

### Start with the PR commits and their parent

For a stacked PR, the parent can belong to another PR. The action fetches the remaining history of the checked out commit if a shallow checkout has no common ancestor with the base branch.

```yaml
jobs:
  get-modified-packages:
    runs-on: ubuntu-latest
    steps:
      - name: Set PR fetch depth
        run: echo "PR_FETCH_DEPTH=$(( ${{ github.event.pull_request.commits }} + 1 ))" >> "${GITHUB_ENV}"

      - name: Checkout PR branch and all PR commits
        uses: actions/checkout@v4
        with:
          ref: ${{ github.event.pull_request.head.sha }}
          fetch-depth: ${{ env.PR_FETCH_DEPTH }}

      - name: Get modified packages
        id: get-modified-packages
        uses: autowarefoundation/autoware-github-actions/get-modified-packages@v1
```

## Inputs

| Name     | Required | Description                                      |
| -------- | -------- | ------------------------------------------------ |
| base-ref | false    | The base branch to search for modified packages. |

## Outputs

| Name              | Description                                            |
| ----------------- | ------------------------------------------------------ |
| modified-packages | The list of ROS packages modified in the pull request. |
