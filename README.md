# markdown-up

[![PyPI - Status](https://img.shields.io/pypi/status/markdown-up)](https://pypi.org/project/markdown-up/)
[![PyPI](https://img.shields.io/pypi/v/markdown-up)](https://pypi.org/project/markdown-up/)
[![GitHub](https://img.shields.io/github/license/craigahobbs/markdown-up-py)](https://github.com/craigahobbs/markdown-up-py/blob/main/LICENSE)
[![PyPI - Python Version](https://img.shields.io/pypi/pyversions/markdown-up)](https://pypi.org/project/markdown-up/)
[![Responsible Maintenance](https://craigahobbs.github.io/responsible-maintenance/badge.svg)](https://craigahobbs.github.io/responsible-maintenance/)

MarkdownUp is a Markdown viewer. This is the MarkdownUp backend application.

To view a Markdown file without installing anything, open the
[MarkdownUp application](https://craigahobbs.github.io/markdown-up/) and click its menu button (☰)
at the top right - it runs in your browser, and it works offline.


## Links

- [MarkdownUp Frontend](https://github.com/craigahobbs/markdown-up#readme)
- [Source code](https://github.com/craigahobbs/markdown-up-py)


## Install MarkdownUp

Use Python's `pip` to install MarkdownUp as follows:

~~~
pip install markdown-up
~~~


## View Local Markdown Files

To start MarkdownUp, open a terminal and run the `markdown-up` application:

~~~
markdown-up
~~~

The `markdown-up` application opens the web browser to the MarkdownUp file browser, which allows you
to view Markdown or HTML files and navigate directories. To view a file, click on its link.

You can view a specific file as follows:

~~~
markdown-up README.md
~~~

To view a Markdown file outside the folder MarkdownUp is serving - a note in another folder, say -
click "Open file…" in the MarkdownUp menu (☰, at the top right) and pick the file, or drop the file on
the page. Click "Paste" in the menu to view the Markdown text you've copied. Click "Files" in the menu
to see the files you've opened, most recent first - click one to view it again, or delete it.
MarkdownUp keeps a copy of the last 50 files in your browser, so open a file again after you change
it. A file opened this way is viewed by itself, so its images and its links to your other files
don't work.

**Note:** MarkdownUp runs entirely offline. It does not use an external service to render Markdown
files.


## Running MarkdownUp

When you run the `markdown-up` application, in addition to opening the web browser, it starts a
[chisel](https://pypi.org/project/chisel/)
backend API application using
[waitress](https://pypi.org/project/waitress/).


### Automatic HTML for Markdown Files

When you run MarkdownUp and click on a Markdown file link, the link navigates to an HTML file that
renders the Markdown file. Every Markdown file hosted by MarkdownUp has a corresponding `.html` file
of the same name. For example, if you run MarkdownUp in a directory that has the following Markdown
files: "README.md" and "CHANGELOG.md". The MarkdownUp service automatically generates "README.html"
and "CHANGELOG.html" files.

The generated `.html` files are HTML stubs for the
[MarkdownUp frontend application](https://github.com/craigahobbs/markdown-up#readme).
All Markdown parsing and rendering are done on the client.


### Command-Line Arguments

The `markdown-up` application has the following command-line arguments:

```
usage: markdown-up [-h] [--host HOST] [-p N] [-t N] [-n] [-r] [-q] [path]

positional arguments:
  path                the file or directory to view (default is ".")

options:
  -h, --help          show this help message and exit
  --host HOST         the host address to bind (default is "127.0.0.1"; "0.0.0.0" in release mode)
  -p, --port N        the application port (default is 8080)
  -t, --threads N     the number of web server threads (default is 8)
  -n, --no-browser    don't open a web browser
  -r, --release       release mode (cache statics, remove documentation and index)
  -q, --quiet         hide access logging
  ```


## MarkdownUp Applications

MarkdownUp applications are Markdown files that contain code. Add a `markdown-script` fenced code
block of [BareScript](https://craigahobbs.github.io/bare-script/language/) to any Markdown file, and
when MarkdownUp renders the file, it runs the script and renders its output in place of the code
block. For example:

~~~markdown
# Hello World

```markdown-script
markdownPrint('Hello, **World**!!')
```
~~~

Applications run entirely in the browser, so no server-side code is required. Use the following
resources to learn more:

- [The BareScript Language](https://craigahobbs.github.io/bare-script/language/)
- [The BareScript Library](https://craigahobbs.github.io/bare-script/library/)
- [MarkdownUp Application Examples](https://craigahobbs.github.io/#var.vPage='MarkdownUp')
- [The BareScript Creator](https://craigahobbs.github.io/bare-script-py/creator/)


### Backend Applications

To write a backend application in BareScript, use the
[bare-script](https://pypi.org/project/bare-script/) package's
[WSGI support](https://craigahobbs.github.io/bare-script-py/wsgi.html).


## Development

This package is developed using [python-build](https://github.com/craigahobbs/python-build#readme).
