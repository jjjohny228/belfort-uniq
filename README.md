# BelfortUniq

## Run

### macOS

Run the app from Terminal:

```bash
cd /Users/gleb/Downloads/BelfortUniq
bash Launcher.command
```

`uv` must be installed on macOS.

### Windows

Run the executable:

```bat
Launcher.exe
```

## Project Structure

The project root should contain these folders:

- `source`
- `result`

Put all input files into the `source` folder.

The `result` folder is used for processed or rendered output files.

## Important

- On macOS, it is better to keep source files inside the project, for example in `source`.
- If you use files from protected macOS folders such as `Documents`, the app may fail because of system permission restrictions.
