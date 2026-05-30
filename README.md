# dotfiles

Personal dotfiles repository for managing and installing configuration files on Linux and Windows using symbolic links. Each directory contains the configuration files for a specific application.

## Linux

Make the script executable:

```bash
chmod +x install.sh
```

### Install a configuration

```bash
./install.sh nvim
```

### Install all configurations

```bash
./install.sh all
```

### Remove a configuration

```bash
./install.sh remove nvim
```

### Remove all configurations

```bash
./install.sh remove all
```

## Notes

- If an application is not supported on the current operating system, the script will display a clear compatibility error.
- On Windows, creating links may require elevated privileges depending on system settings.
- All changes made by the scripts can be reverted using the corresponding `remove` command.
