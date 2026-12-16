# Dendrites class: setting up the exercises

In the dendrites class we do two exercises in Python, using Jupyter notebooks and the simulators
Brian2 and Dendrify. Please install everything at home before the class: it takes about
15 minutes and there will be no time to do it during the session.

You need a laptop (Windows, macOS or Linux) and an internet connection. You do not need to have
Python installed already.

## Step 1. Download the course material

The material is in this GitHub repository: https://github.com/JuliaSNN/CompNeuro.jl

If you have git, open a terminal and run:

```
git clone https://github.com/JuliaSNN/CompNeuro.jl
cd CompNeuro.jl
```

If you do not have git, open the link above, click the green **Code** button, then
**Download ZIP**. Unzip the file and open a terminal inside the unzipped folder
(it is called `CompNeuro.jl-main`).

The repository is shared with another class of the course, so it also contains Julia files
(the folders whose name starts with `Lecture`, the folders `src`, `test` and `assets`, and the
file `Project.toml`). They are for that other class: leave them where they are, you do not need
them for the dendrites class. Everything we use is in the folder `Dendrites`.

How to open a terminal in a folder:
- Windows: open the folder in the File Explorer, type `cmd` in the address bar and press Enter.
- macOS: right-click the folder in Finder, then *Services → New Terminal at Folder*.
- Linux: right-click inside the folder, then *Open in Terminal*.

## Step 2. Install uv

uv is a small program that installs Python and the packages we need, without changing anything
else on your computer.

On macOS or Linux, run in the terminal:

```
curl -LsSf https://astral.sh/uv/install.sh | sh
```

On Windows, open PowerShell and run:

```
powershell -ExecutionPolicy ByPass -c "irm https://astral.sh/uv/install.ps1 | iex"
```

Then close the terminal, open a new one in the course folder, and check that this command
prints a version number:

```
uv --version
```

## Step 3. Install the Python environment

In the course folder (the one that contains the file `pyproject.toml`), run:

```
uv sync
```

This downloads Python and all the packages into a folder called `.venv`. It can take a few
minutes the first time.

To check that it worked, run:

```
uv run python -c "import brian2, dendrify; print('OK')"
```

You should see `OK`.

## Step 4. Open the notebooks

Still in the course folder, run:

```
uv run jupyter notebook Dendrites/
```

Jupyter opens in your browser. The exercises are in the folder `exercises`. Open
`Ex1_F_factor.ipynb` and run the first cell (Shift + Enter). If you get no error, you are ready
for the class.

To stop Jupyter, go back to the terminal and press Ctrl + C.

If you prefer VS Code, open the course folder in VS Code, open a notebook, click *Select Kernel*
in the top right corner and choose the Python in `.venv`.

## If something goes wrong

- `uv` is not found: close the terminal and open a new one after installing uv.
- `Failed to spawn: jupyter` or `No pyproject.toml found`: you are not in the course folder.
  Move into the folder that contains `pyproject.toml` and try again.
- Warnings about a C++ compiler: you can ignore them.
- If you already use Python and prefer pip, this also works from the course folder:
  `python3 -m venv .venv`, then activate it (`source .venv/bin/activate`, or
  `.venv\Scripts\activate` on Windows), then `pip install -r requirements.txt`.

If it still does not work, write to me before the class or come ten minutes early with your
laptop.
